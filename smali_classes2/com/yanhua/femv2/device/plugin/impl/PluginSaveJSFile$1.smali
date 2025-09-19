.class Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile$1;
.super Ljava/lang/Object;
.source "PluginSaveJSFile.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile;->usrSavePath(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile;

.field final synthetic val$promptDlg:Lcom/yanhua/femv2/ui/dlg/PromptDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile;Lcom/yanhua/femv2/ui/dlg/PromptDlg;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile$1;->this$0:Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile;

    iput-object p2, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile$1;->val$promptDlg:Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 94
    iget-object p1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveJSFile$1;->val$promptDlg:Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->dismiss()V

    return-void
.end method
