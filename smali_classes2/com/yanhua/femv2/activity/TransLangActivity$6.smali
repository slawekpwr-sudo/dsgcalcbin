.class Lcom/yanhua/femv2/activity/TransLangActivity$6;
.super Ljava/lang/Object;
.source "TransLangActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/TransLangActivity;->showNetErrorDlg()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/TransLangActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/TransLangActivity;)V
    .locals 0

    .line 291
    iput-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$6;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 294
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$6;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;-><init>(Landroid/content/Context;)V

    .line 295
    iget-object v1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$6;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    const v2, 0x7f100245

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/activity/TransLangActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    .line 296
    iget-object v1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$6;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {v1, v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$1002(Lcom/yanhua/femv2/activity/TransLangActivity;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 297
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity$6;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$1000(Lcom/yanhua/femv2/activity/TransLangActivity;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
