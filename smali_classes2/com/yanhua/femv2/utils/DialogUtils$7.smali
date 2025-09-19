.class Lcom/yanhua/femv2/utils/DialogUtils$7;
.super Ljava/lang/Object;
.source "DialogUtils.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/utils/DialogUtils;->showTip(Landroid/content/Context;Ljava/lang/String;Lcom/yanhua/femv2/utils/DialogUtils$CallBack;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/utils/DialogUtils;

.field final synthetic val$callBack:Lcom/yanhua/femv2/utils/DialogUtils$CallBack;

.field final synthetic val$dlg:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/utils/DialogUtils;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;Lcom/yanhua/femv2/utils/DialogUtils$CallBack;)V
    .locals 0

    .line 243
    iput-object p1, p0, Lcom/yanhua/femv2/utils/DialogUtils$7;->this$0:Lcom/yanhua/femv2/utils/DialogUtils;

    iput-object p2, p0, Lcom/yanhua/femv2/utils/DialogUtils$7;->val$dlg:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    iput-object p3, p0, Lcom/yanhua/femv2/utils/DialogUtils$7;->val$callBack:Lcom/yanhua/femv2/utils/DialogUtils$CallBack;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs dlgTapBtn(JII[Ljava/lang/String;)V
    .locals 0

    .line 246
    iget-object p1, p0, Lcom/yanhua/femv2/utils/DialogUtils$7;->val$dlg:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 247
    iget-object p1, p0, Lcom/yanhua/femv2/utils/DialogUtils$7;->val$dlg:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->dismiss()V

    :cond_0
    if-nez p4, :cond_1

    .line 249
    iget-object p1, p0, Lcom/yanhua/femv2/utils/DialogUtils$7;->val$callBack:Lcom/yanhua/femv2/utils/DialogUtils$CallBack;

    invoke-interface {p1}, Lcom/yanhua/femv2/utils/DialogUtils$CallBack;->onSure()V

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    if-ne p1, p4, :cond_2

    .line 251
    iget-object p1, p0, Lcom/yanhua/femv2/utils/DialogUtils$7;->val$callBack:Lcom/yanhua/femv2/utils/DialogUtils$CallBack;

    invoke-interface {p1}, Lcom/yanhua/femv2/utils/DialogUtils$CallBack;->onClose()V

    :cond_2
    :goto_0
    return-void
.end method
