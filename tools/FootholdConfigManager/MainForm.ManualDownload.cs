namespace FootholdConfigManager;

internal sealed partial class MainForm
{
    private TableLayoutPanel? _manualDownloadRow;
    private Label? _manualDownloadDetail;
    private Button? _manualDownloadAction;
    private bool _manualDownloading;

    private TableLayoutPanel BuildManualDownloadRow()
    {
        var row = new TableLayoutPanel
        {
            Name = "FilesUpdatesManual", AutoSize = true, Dock = DockStyle.Top,
            ColumnCount = 3, RowCount = 1, Margin = new Padding(0, Zoomed(10), 0, Zoomed(12)),
            Padding = new Padding(Zoomed(12))
        };
        row.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
        row.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        row.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
        row.Paint += (_, e) =>
        {
            using var pen = new Pen(BorderColor);
            using var outline = ConfigSearchSurface.RoundedRectangle(new RectangleF(.5f, .5f,
                Math.Max(1, row.Width - 1), Math.Max(1, row.Height - 1)), 5);
            e.Graphics.DrawPath(pen, outline);
        };
        var icon = new Panel
        {
            Name = "FilesUpdatesManualIcon", Anchor = AnchorStyles.None,
            Size = new Size(Zoomed(20), Zoomed(20)), Margin = new Padding(0, 0, Zoomed(9), 0)
        };
        icon.Paint += (_, e) => DrawCategoryIcon(e.Graphics, "Book", icon.ClientRectangle, BrandColor);
        row.Controls.Add(icon, 0, 0);

        var info = MissionFilesColumn("FilesUpdatesManualInfo");
        info.Dock = DockStyle.Fill;
        var title = LocalizedMissionFilesLabel("Foothold Manual", 1.1f, FontStyle.Bold);
        title.Name = "FilesUpdatesManualTitle";
        title.Margin = new Padding(0, 0, 0, Zoomed(2));
        _manualDownloadDetail = MissionFilesLabel("", .85f);
        _manualDownloadDetail.Name = "FilesUpdatesManualDetail";
        _manualDownloadDetail.Margin = Padding.Empty;
        AddMissionFilesControl(info, title);
        AddMissionFilesControl(info, _manualDownloadDetail);
        row.Controls.Add(info, 1, 0);

        _manualDownloadAction = LocalizedMissionFilesButton("FilesUpdatesManualDownload", "Download manual…",
            async () => await DownloadManualAsync());
        ((PreviewButton)_manualDownloadAction).SelectionEmphasis = true;
        _manualDownloadAction.Anchor = AnchorStyles.Right;
        _manualDownloadAction.Margin = new Padding(Zoomed(10), 0, 0, 0);
        row.Controls.Add(_manualDownloadAction, 2, 0);
        return row;
    }

    private void RefreshManualDownloadPresentation(ManualDownloadInfo? manual)
    {
        _manualDownloadDetail!.Text = manual is null ? ManagerLocalization.Translate("Manual PDF unavailable")
            : $"v{manual.Version} · PDF";
        _manualDownloadAction!.Enabled = manual is not null && !_manualDownloading && !_updatesInstalling;
    }

    private static SaveFileDialog CreateManualSaveDialog(Version version) => new()
    {
        Title = ManagerLocalization.Translate("Save Foothold Manual"),
        FileName = $"Foothold Manual v{version}.pdf",
        InitialDirectory = WindowsSavedGames.DownloadsDirectory,
        Filter = ManagerLocalization.Translate("PDF files (*.pdf)") + "|*.pdf",
        DefaultExt = "pdf", OverwritePrompt = true, RestoreDirectory = true
    };

    private async Task DownloadManualAsync()
    {
        if (_manualDownloading || _updatesInstalling || _updatesResult?.Manual.Data is not { } manual) return;
        using var dialog = CreateManualSaveDialog(manual.Version);
        if (dialog.ShowDialog(this) != DialogResult.OK) return;

        _manualDownloading = true;
        _manualDownloadAction!.Enabled = false;
        var token = _updatesLifetime.Token;
        try
        {
            SetStatus(ManagerLocalization.Translate("Downloading {0}…", Path.GetFileName(dialog.FileName)));
            using var download = new MissionDownloadService();
            await download.SaveManualAsync(manual, dialog.FileName, token);
            if (!IsDisposed && !Disposing)
                SetStatus(ManagerLocalization.Translate("Manual saved to {0}", dialog.FileName));
        }
        catch (OperationCanceledException) when (token.IsCancellationRequested) { }
        catch (Exception error) when (error is IOException or InvalidDataException or HttpRequestException
            or UnauthorizedAccessException or OperationCanceledException)
        {
            if (!IsDisposed && !Disposing)
            {
                var message = ManagerLocalization.Translate("Could not download the Foothold Manual.");
                SetStatus(message);
                MessageBox.Show(this, message, ManagerLocalization.Translate("Foothold Manual"),
                    MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }
        finally
        {
            _manualDownloading = false;
            if (!IsDisposed && !Disposing)
                RefreshManualDownloadPresentation(_updatesResult?.Manual.Data);
        }
    }
}
