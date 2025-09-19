.class public Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile;
.super Lcom/yanhua/femv2/device/plugin/Plugin;
.source "PluginSaveJSFile.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$FSDListener;


# static fields
.field private static final MARK_FILE_DATA:Ljava/lang/String; = "fileData"

.field private static final MARK_FILE_NAME:Ljava/lang/String; = "fileName"


# instance fields
.field private mCallbackId:Ljava/lang/String;

.field private saveData:[B


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/plugin/Plugin;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V

    return-void
.end method

.method private response(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 74
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "stringJson"

    .line 75
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "callbackId"

    .line 76
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0xbdb

    .line 77
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile;->sendCommandToUI(ILjava/lang/Object;)V

    return-void
.end method

.method private showFileSaveDlg(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 61
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    iget-object v1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;-><init>(Landroid/content/Context;)V

    .line 62
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->setCurrentDir(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    .line 63
    invoke-virtual {v0, p2}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->setFileName(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    .line 64
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->setListener(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$FSDListener;)V

    .line 65
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->show()V

    return-void
.end method


# virtual methods
.method public execute(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, "fileData"

    const-string v1, "fileName"

    .line 36
    iput-object p3, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile;->mCallbackId:Ljava/lang/String;

    const/4 p3, 0x0

    const/16 v2, 0xbda

    if-eq p1, v2, :cond_0

    .line 39
    iget-object p1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile;->mContext:Landroid/content/Context;

    iget-object p2, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile;->mContext:Landroid/content/Context;

    const v0, 0x7f10003e

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-object p3

    .line 43
    :cond_0
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 45
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 46
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_1
    move-object p2, p3

    .line 48
    :goto_0
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 49
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_2
    move-object p1, p3

    :goto_1
    const-string v0, "UTF-8"

    .line 51
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile;->saveData:[B

    const-string p1, "js_files"

    .line 52
    invoke-static {p1}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile;->showFileSaveDlg(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 54
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    return-object p3
.end method

.method public usrSavePath(Ljava/lang/String;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    .line 84
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile;->saveData:[B

    invoke-static {v0, p1}, Lcom/yanhua/femv2/utils/FileUtils;->write([BLjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 86
    new-instance v1, Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    iget-object v2, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile;->mContext:Landroid/content/Context;

    const v3, 0x7f1100ca

    invoke-direct {v1, v2, v3}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;-><init>(Landroid/content/Context;I)V

    const/4 v2, 0x0

    .line 87
    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setCancelable(Z)V

    .line 88
    iget-object v2, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile;->mContext:Landroid/content/Context;

    const v3, 0x7f100175

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    move-result-object v2

    .line 89
    invoke-virtual {v2, p1}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    move-result-object p1

    iget-object v2, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile;->mContext:Landroid/content/Context;

    const v3, 0x7f100539

    .line 90
    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile$1;

    invoke-direct {v3, p0, v1}, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile$1;-><init>(Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile;Lcom/yanhua/femv2/ui/dlg/PromptDlg;)V

    invoke-virtual {p1, v2, v3}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setLeftButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    move-result-object p1

    const/4 v1, 0x1

    .line 97
    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->setMessageCopyable(Z)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    move-result-object p1

    .line 98
    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->show()V

    goto :goto_0

    .line 100
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile;->mContext:Landroid/content/Context;

    const v2, 0x7f1005e8

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    if-eqz v0, :cond_2

    const-string p1, "0"

    goto :goto_1

    :cond_2
    const-string p1, "1"

    :goto_1
    if-eqz v0, :cond_3

    .line 102
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    const v1, 0x7f100004

    goto :goto_2

    :cond_3
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    const v1, 0x7f10015e

    :goto_2
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/common/AppContext;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 101
    invoke-static {p1, v0}, Lcom/yanhua/femv2/device/plugin/PluginResult;->json(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 103
    iget-object v0, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile;->mCallbackId:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile;->response(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
