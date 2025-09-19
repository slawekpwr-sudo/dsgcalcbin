.class Lcom/yanhua/femv2/activity/AuthorizationAddActivity$2;
.super Ljava/lang/Object;
.source "AuthorizationAddActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->showDialog(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/AuthorizationAddActivity;

.field final synthetic val$mdialog:Lcom/yanhua/femv2/ui/dlg/AlertDlg;

.field final synthetic val$resultcode:I


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/AuthorizationAddActivity;ILcom/yanhua/femv2/ui/dlg/AlertDlg;)V
    .locals 0

    .line 163
    iput-object p1, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$2;->this$0:Lcom/yanhua/femv2/activity/AuthorizationAddActivity;

    iput p2, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$2;->val$resultcode:I

    iput-object p3, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$2;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs dlgTapBtn(JII[Ljava/lang/String;)V
    .locals 0

    .line 167
    iget p1, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$2;->val$resultcode:I

    const/4 p2, 0x4

    if-ne p1, p2, :cond_0

    .line 168
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$2;->this$0:Lcom/yanhua/femv2/activity/AuthorizationAddActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->finish()V

    const/4 p1, 0x1

    .line 169
    sput-boolean p1, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->needRefresh:Z

    .line 171
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$2;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->dismiss()V

    return-void
.end method
