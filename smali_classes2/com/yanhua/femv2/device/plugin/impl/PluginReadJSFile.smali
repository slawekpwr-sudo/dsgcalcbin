.class public Lcom/yanhua/femv2/device/plugin/impl/PluginReadJSFile;
.super Lcom/yanhua/femv2/device/plugin/Plugin;
.source "PluginReadJSFile.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$FSDListener;


# instance fields
.field callbackId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/plugin/Plugin;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V

    return-void
.end method

.method private response(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 45
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "stringJson"

    .line 46
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "callbackId"

    .line 47
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0xbdb

    .line 48
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/plugin/impl/PluginReadJSFile;->sendCommandToUI(ILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public execute(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 30
    iput-object p3, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginReadJSFile;->callbackId:Ljava/lang/String;

    .line 31
    new-instance p1, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    iget-object p2, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginReadJSFile;->mContext:Landroid/content/Context;

    invoke-direct {p1, p2}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;-><init>(Landroid/content/Context;)V

    const-string p2, "js_files"

    .line 32
    invoke-static {p2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->setCurrentDir(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    .line 33
    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->setListener(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$FSDListener;)V

    .line 34
    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->show()V

    const-string p1, ""

    return-object p1
.end method

.method public usrSelectedPath(Ljava/lang/String;)V
    .locals 3

    if-nez p1, :cond_0

    .line 53
    iget-object p1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginReadJSFile;->mContext:Landroid/content/Context;

    const-string v0, "\u7528\u6237\u53d6\u6d88\u64cd\u4f5c"

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 58
    :try_start_0
    new-instance v1, Ljava/lang/String;

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->getFileByte(Ljava/io/File;)[B

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/String;-><init>([B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 60
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 62
    :goto_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "0"

    goto :goto_1

    :cond_1
    const-string p1, "1"

    :goto_1
    invoke-static {p1, v0}, Lcom/yanhua/femv2/device/plugin/PluginResult;->json(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 64
    iget-object v0, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginReadJSFile;->callbackId:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/plugin/impl/PluginReadJSFile;->response(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
