using System.Runtime.InteropServices;

namespace FootholdConfigManager;

internal sealed partial class MainForm
{
    // Native list selection and wheel/keyboard scrolling stay with the owner.
    // Its non-client bar uses the same geometry and paint as the manager's bars.
    internal sealed class PopupScrollbarWindow : NativeWindow, IDisposable
    {
        private const int HorizontalHit = 6, VerticalHit = 7;
        private readonly Control _owner;
        private readonly bool _dialogControl;
        private int _hover, _dragging;
        private bool _instantOpening;
        private int _grabOffset;
        private IntPtr _previousCapture;

        internal PopupScrollbarWindow(ComboBox owner) => _owner = owner;
        internal PopupScrollbarWindow(ListBox owner) => _owner = owner;

        private static readonly System.Runtime.CompilerServices.ConditionalWeakTable<Control, PopupScrollbarWindow> DialogBars = new();

        // Frames and palette refreshes can visit the same list. Attach only once per control.
        internal static void AttachToDialogControl(Control control) =>
            DialogBars.GetValue(control, AttachDialogBar);

        private static PopupScrollbarWindow AttachDialogBar(Control control)
        {
            var presenter = new PopupScrollbarWindow(control);
            control.HandleCreated += (_, _) => presenter.Attach();
            control.HandleDestroyed += (_, _) => { presenter.EndDrag(); presenter.ReleaseHandle(); };
            control.Disposed += (_, _) => presenter.Dispose();
            if (control.IsHandleCreated) presenter.Attach();
            return presenter;
        }

        private PopupScrollbarWindow(Control owner)
        {
            _owner = owner;
            _dialogControl = true;
        }

        internal void Attach()
        {
            if (_owner is not ComboBox)
            {
                if (Handle != _owner.Handle) { ReleaseHandle(); AssignHandle(_owner.Handle); }
                return;
            }
            var info = new ComboInfo { Size = Marshal.SizeOf<ComboInfo>() };
            if (!GetComboBoxInfo(_owner.Handle, ref info) || info.List == IntPtr.Zero) return;
            if (Handle != info.List) { ReleaseHandle(); AssignHandle(info.List); }
        }

        internal static void TrackClientLeave(IntPtr window)
        {
            var tracking = new Tracking { Size = (uint)Marshal.SizeOf<Tracking>(), Flags = 2, Window = window };
            TrackMouseEvent(ref tracking);
        }

        internal void PrepareInstantOpening() => _instantOpening = true;
        internal void CancelInstantOpening() => _instantOpening = false;

        private readonly record struct Track(int Hit, Rectangle Bounds, Rectangle Thumb, ScrollInfo Range)
        {
            internal bool Vertical => Hit == VerticalHit;
            internal bool Visible => Hit != 0;
            internal int Coordinate(Point point) => Vertical ? point.Y : point.X;
            internal int ThumbStart => Vertical ? Thumb.Top : Thumb.Left;
            internal int ThumbLength => Vertical ? Thumb.Height : Thumb.Width;
            internal int TrackStart => Vertical ? Bounds.Top : Bounds.Left;
            internal int Travel => (Vertical ? Bounds.Height : Bounds.Width) - ThumbLength;
        }

        private Track GetTrack(int hit, NativeRect window)
        {
            var vertical = hit == VerticalHit;
            var scroll = new ScrollInfo { Size = (uint)Marshal.SizeOf<ScrollInfo>(), Mask = 7 };
            var info = new BarInfo { Size = (uint)Marshal.SizeOf<BarInfo>() };
            const uint invisible = 0x8000, offscreen = 0x10000;
            if (!GetScrollBarInfo(Handle, vertical ? -5 : -6, ref info)
                || (_dialogControl && (info.State & (invisible | offscreen)) != 0)
                || !GetScrollInfo(Handle, vertical ? 1 : 0, ref scroll)
                || info.Bounds.Right <= info.Bounds.Left || info.Bounds.Bottom <= info.Bounds.Top) return default;
            var bar = Rectangle.FromLTRB(info.Bounds.Left - window.Left, info.Bounds.Top - window.Top,
                info.Bounds.Right - window.Left, info.Bounds.Bottom - window.Top);
            var thumb = SlimScrollbarWindow.CalculateThumbBounds(vertical, bar.Size, scroll.Min, scroll.Max,
                (int)scroll.Page, scroll.Position, _owner.Font.SizeInPoints / BaseFontSize * _owner.DeviceDpi / 96f, true);
            if (!thumb.IsEmpty) thumb.Offset(bar.Location);
            if (!_dialogControl && thumb.IsEmpty) return default;
            return new Track(hit, bar, thumb, scroll);
        }

        private Track GetTrack(int hit) => GetWindowRect(Handle, out var window) ? GetTrack(hit, window) : default;

        private int TrackAt(Point point)
        {
            if (GetTrack(VerticalHit).Bounds.Contains(point)) return VerticalHit;
            return _dialogControl && GetTrack(HorizontalHit).Bounds.Contains(point) ? HorizontalHit : 0;
        }

        // Avoid scrollbar queries on single-line edits and use native tree and report scrolling.
        private bool FrameOnly => _owner is TextBox { Multiline: false } or TextBox { ScrollBars: ScrollBars.None };

        private bool HasFrame => _dialogControl && _owner is
            TextBoxBase { BorderStyle: not BorderStyle.None } or ListBox { BorderStyle: not BorderStyle.None } or
            TreeView { BorderStyle: not BorderStyle.None } or ListView { BorderStyle: not BorderStyle.None };

        private void DrawInputFrame(Graphics graphics, NativeRect window)
        {
            var origin = new NativePoint();
            ClientToScreen(Handle, ref origin);
            int edge = origin.X - window.Left;
            if (edge < 1) return;
            var bounds = new Rectangle(0, 0, window.Right - window.Left, window.Bottom - window.Top);
            var state = graphics.Save();
            // The edit control owns its contents, selection and caret. Only paint the non-client edge.
            graphics.ExcludeClip(Rectangle.Inflate(bounds, -edge, -edge));
            using var back = new SolidBrush(_owner.Parent?.BackColor ?? MainBackground);
            graphics.FillRectangle(back, bounds);
            InputChrome.DrawFrame(graphics, bounds, _owner.BackColor,
                _owner.Focused ? BrandColor : ControlBorderColor, _owner.DeviceDpi / 96f);
            graphics.Restore(state);
        }

        private bool Draw(IntPtr providedDc = default)
        {
            if (!GetWindowRect(Handle, out var window)) return false;
            var vertical = FrameOnly ? default : GetTrack(VerticalHit, window);
            var horizontal = _dialogControl && !FrameOnly ? GetTrack(HorizontalHit, window) : default;
            if (!vertical.Visible && !horizontal.Visible && !HasFrame) return false;
            var dc = providedDc != IntPtr.Zero ? providedDc : GetWindowDC(Handle);
            if (dc == IntPtr.Zero) return false;
            try
            {
                using var graphics = Graphics.FromHdc(dc);
                if (HasFrame) DrawInputFrame(graphics, window);
                DrawTrack(vertical);
                DrawTrack(horizontal);
                if (vertical.Visible && horizontal.Visible)
                {
                    var corner = new Rectangle(vertical.Bounds.Left, horizontal.Bounds.Top, vertical.Bounds.Width, horizontal.Bounds.Height);
                    SlimScrollbarWindow.DrawPresentation(graphics, corner, Rectangle.Empty, false);
                }
                if (_owner is ComboBox)
                {
                    using var border = new Pen(ControlBorderColor);
                    graphics.DrawRectangle(border, 0, 0, window.Right - window.Left - 1, window.Bottom - window.Top - 1);
                }
                return true;

                void DrawTrack(Track track)
                {
                    if (!track.Visible) return;
                    using var buffer = BufferedGraphicsManager.Current.Allocate(graphics, track.Bounds);
                    SlimScrollbarWindow.DrawPresentation(buffer.Graphics, track.Bounds, track.Thumb,
                        _hover == track.Hit || _dragging == track.Hit);
                    buffer.Render(graphics);
                }
            }
            finally { if (providedDc == IntPtr.Zero) ReleaseDC(Handle, dc); }
        }

        private Point Pointer(IntPtr packed, bool client)
        {
            var point = new NativePoint { X = unchecked((short)(long)packed), Y = unchecked((short)((long)packed >> 16)) };
            if (client) ClientToScreen(Handle, ref point);
            GetWindowRect(Handle, out var window);
            return new Point(point.X - window.Left, point.Y - window.Top);
        }

        private void ScrollTo(Track track, int value)
        {
            var range = track.Range;
            var maximum = Math.Max(range.Min, range.Max - (int)range.Page + 1);
            var position = Math.Clamp(value, range.Min, maximum);
            switch (_owner)
            {
                case ScrollableControl container:
                    var offset = container.AutoScrollPosition;
                    container.AutoScrollPosition = track.Vertical ? new Point(-offset.X, position) : new Point(position, -offset.Y);
                    break;
                case TreeView tree when track.Vertical:
                    // TreeView ignores synthetic thumb positions. Move through visible nodes only.
                    var top = tree.TopNode;
                    for (int i = range.Position; i != position && top is not null; i += Math.Sign(position - i))
                        top = i < position ? top.NextVisibleNode : top.PrevVisibleNode;
                    if (top is not null) tree.TopNode = top;
                    break;
                case ListView list:
                    if (track.Vertical)
                    {
                        if (position < list.Items.Count) list.TopItem = list.Items[position];
                    }
                    else
                        SendMessage(Handle, 0x1014, new IntPtr(position - range.Position), IntPtr.Zero); // LVM_SCROLL
                    break;
                case TextBox:
                    if (track.Vertical)
                        SendMessage(Handle, 0x00B6, IntPtr.Zero, new IntPtr(position - range.Position)); // EM_LINESCROLL
                    else
                        SendMessage(Handle, 0x0114, new IntPtr((Math.Min(position, ushort.MaxValue) << 16) | 4), IntPtr.Zero);
                    break;
                case RichTextBox:
                    var point = new NativePoint();
                    SendMessage(Handle, 0x04DD, IntPtr.Zero, ref point); // EM_GETSCROLLPOS
                    if (track.Vertical) point.Y = position;
                    else point.X = position;
                    SendMessage(Handle, 0x04DE, IntPtr.Zero, ref point); // EM_SETSCROLLPOS
                    break;
                default:
                    if (track.Vertical)
                        SendMessage(Handle, 0x0197, new IntPtr(position), IntPtr.Zero); // LB_SETTOPINDEX
                    else
                        SendMessage(Handle, 0x0114, new IntPtr((Math.Min(position, ushort.MaxValue) << 16) | 4),
                            IntPtr.Zero); // WM_HSCROLL / SB_THUMBPOSITION
                    break;
            }
        }

        internal void EndDrag()
        {
            _hover = 0;
            if (_dragging == 0) return;
            _dragging = 0;
            if (GetCapture() == Handle && _previousCapture != Handle)
            {
                if (_owner is ComboBox { DroppedDown: true } && _previousCapture != IntPtr.Zero) SetCapture(_previousCapture);
                else ReleaseCapture();
            }
        }

        protected override void WndProc(ref Message message)
        {
            if (_owner is ComboBox combo)
            {
                if (message.Msg is 0x0201 or 0x0203 or 0x00A1 or 0x00A3) InputChrome.SetChoiceMouseFocus(combo, true);
                else if (message.Msg is 0x0100 or 0x0104) InputChrome.SetChoiceMouseFocus(combo, false);
            }
            if (message.Msg == 0x0046 && _instantOpening) // WM_WINDOWPOSCHANGING: show at native final placement, before animation.
            {
                _instantOpening = false;
                var position = Marshal.PtrToStructure<WindowPosition>(message.LParam);
                position.Flags |= 0x0050; // SWP_SHOWWINDOW | SWP_NOACTIVATE, including unchanged placement on repeat opens.
                Marshal.StructureToPtr(position, message.LParam, false);
                base.WndProc(ref message);
                return;
            }
            if (SystemInformation.HighContrast) { base.WndProc(ref message); return; }
            if (FrameOnly)
            {
                if (message.Msg == 0x0085 && HasFrame && _owner is TextBox && Draw())
                {
                    message.Result = IntPtr.Zero;
                    return;
                }
                base.WndProc(ref message);
                if (message.Msg is 0x0085 or 0x0007 or 0x0008 or 0x0005) Draw();
                if (message.Msg == 0x0317 && message.WParam != IntPtr.Zero && ((long)message.LParam & 2) != 0) Draw(message.WParam);
                return;
            }
            switch (message.Msg)
            {
                case 0x0085: // WM_NCPAINT: never flash the native white track first.
                    if (Draw()) { message.Result = IntPtr.Zero; return; }
                    break;
                case 0x00A1: // WM_NCLBUTTONDOWN
                case 0x00A3: // WM_NCLBUTTONDBLCLK
                case 0x0201: // Captured popup input arrives as client mouse messages.
                case 0x0203:
                    var point = Pointer(message.LParam, message.Msg is 0x0201 or 0x0203);
                    var hit = TrackAt(point);
                    if (hit == 0) break;
                    var track = GetTrack(hit);
                    if (track.Thumb.Contains(point))
                    {
                        _grabOffset = track.Coordinate(point) - track.ThumbStart;
                        _dragging = hit;
                        _previousCapture = GetCapture();
                        if (_previousCapture != Handle) SetCapture(Handle);
                    }
                    else if (!track.Thumb.IsEmpty)
                    {
                        var page = (int)track.Range.Page;
                        ScrollTo(track, track.Range.Position + (track.Coordinate(point) < track.ThumbStart ? -page : page));
                    }
                    Draw(); message.Result = IntPtr.Zero; return;
                case 0x00A0: // WM_NCMOUSEMOVE
                    var hovered = (int)message.WParam;
                    if (hovered == VerticalHit || _dialogControl && hovered == HorizontalHit)
                    {
                        if (_hover == 0)
                        {
                            var tracking = new Tracking { Size = (uint)Marshal.SizeOf<Tracking>(), Flags = 2 | 16, Window = Handle };
                            TrackMouseEvent(ref tracking);
                        }
                        _hover = hovered; Draw(); message.Result = IntPtr.Zero; return;
                    }
                    break;
                case 0x02A2: // WM_NCMOUSELEAVE
                    _hover = 0; Draw(); message.Result = IntPtr.Zero; return;
                case 0x0200: // WM_MOUSEMOVE while captured
                    var pointer = Pointer(message.LParam, true);
                    if (_dragging != 0)
                    {
                        var draggedTrack = GetTrack(_dragging);
                        var range = draggedTrack.Range;
                        if (draggedTrack.Travel > 0)
                            ScrollTo(draggedTrack, range.Min + (int)Math.Round((double)Math.Clamp(
                                draggedTrack.Coordinate(pointer) - draggedTrack.TrackStart - _grabOffset, 0, draggedTrack.Travel) /
                                draggedTrack.Travel * (Math.Max(range.Min, range.Max - (int)range.Page + 1) - range.Min)));
                        Draw(); message.Result = IntPtr.Zero; return;
                    }
                    var hover = TrackAt(pointer);
                    if (_hover != hover) { _hover = hover; Draw(); }
                    if (hover != 0) { message.Result = IntPtr.Zero; return; }
                    break;
                case 0x0202: // WM_LBUTTONUP
                    if (_dragging != 0) { EndDrag(); Draw(); message.Result = IntPtr.Zero; return; }
                    break;
                case 0x0215: _dragging = 0; break; // WM_CAPTURECHANGED
            }
            base.WndProc(ref message);
            if (message.Msg is 0x0007 or 0x0008 or 0x000F or 0x0114 or 0x0115 or 0x020A or 0x020E or 0x0100 or 0x0005) Draw();
            if (_owner is ListBox && message.Msg is 0x0197 or 0x0186 or 0x0180 or 0x0182 or 0x0184) Draw();
            if (message.Msg == 0x0317 && message.WParam != IntPtr.Zero && ((long)message.LParam & 2) != 0) Draw(message.WParam);
        }

        public void Dispose() { CancelInstantOpening(); EndDrag(); ReleaseHandle(); }
        [StructLayout(LayoutKind.Sequential)] private struct WindowPosition { public IntPtr Window, InsertAfter; public int X, Y, Width, Height; public uint Flags; }
        [StructLayout(LayoutKind.Sequential)] private struct NativeRect { public int Left, Top, Right, Bottom; }
        [StructLayout(LayoutKind.Sequential)] private struct NativePoint { public int X, Y; }
        [StructLayout(LayoutKind.Sequential)] private struct ComboInfo { public int Size; public NativeRect Item, Button; public int State; public IntPtr Combo, Edit, List; }
        [StructLayout(LayoutKind.Sequential)] private struct ScrollInfo { public uint Size, Mask; public int Min, Max; public uint Page; public int Position, TrackPosition; }
        [StructLayout(LayoutKind.Sequential)] private struct BarInfo
        {
            public uint Size;
            public NativeRect Bounds;
            public int ButtonSize, ThumbTop, ThumbBottom, Reserved;
            public uint State, TopArrowState, BeforeThumbState, ThumbState, AfterThumbState, BottomArrowState;
        }
        [StructLayout(LayoutKind.Sequential)] private struct Tracking { public uint Size, Flags; public IntPtr Window; public uint Time; }
        [DllImport("user32.dll")] private static extern bool GetComboBoxInfo(IntPtr window, ref ComboInfo info);
        [DllImport("user32.dll")] private static extern bool IsWindowVisible(IntPtr window);
        [DllImport("user32.dll")] private static extern bool ShowWindow(IntPtr window, int command);
        [DllImport("user32.dll")] private static extern bool GetWindowRect(IntPtr window, out NativeRect rect);
        [DllImport("user32.dll")] private static extern bool GetScrollBarInfo(IntPtr window, int objectId, ref BarInfo info);
        [DllImport("user32.dll")] private static extern bool GetScrollInfo(IntPtr window, int bar, ref ScrollInfo info);
        [DllImport("user32.dll")] private static extern IntPtr GetWindowDC(IntPtr window);
        [DllImport("user32.dll")] private static extern int ReleaseDC(IntPtr window, IntPtr dc);
        [DllImport("user32.dll")] private static extern bool ClientToScreen(IntPtr window, ref NativePoint point);
        [DllImport("user32.dll")] private static extern IntPtr GetCapture();
        [DllImport("user32.dll")] private static extern IntPtr SetCapture(IntPtr window);
        [DllImport("user32.dll")] private static extern bool ReleaseCapture();
        [DllImport("user32.dll")] private static extern bool TrackMouseEvent(ref Tracking tracking);
        [DllImport("user32.dll", EntryPoint = "SendMessageW")] private static extern IntPtr SendMessage(IntPtr window, uint message, IntPtr wParam, IntPtr lParam);
        [DllImport("user32.dll", EntryPoint = "SendMessageW")] private static extern IntPtr SendMessage(IntPtr window, uint message, IntPtr wParam, ref NativePoint point);
    }
}
