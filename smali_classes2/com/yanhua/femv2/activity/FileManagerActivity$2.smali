.class Lcom/yanhua/femv2/activity/FileManagerActivity$2;
.super Ljava/lang/Object;
.source "FileManagerActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/FileManagerActivity;->onOkBtn(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

.field final synthetic val$dlg:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

.field final synthetic val$file:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/FileManagerActivity;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;Ljava/io/File;)V
    .locals 0

    .line 209
    iput-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$2;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$2;->val$dlg:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    iput-object p3, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$2;->val$file:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs dlgTapBtn(JII[Ljava/lang/String;)V
    .locals 0

    .line 212
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$2;->val$dlg:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->cancel()V

    if-nez p4, :cond_1

    .line 214
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$2;->val$file:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 215
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$2;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$2;->val$file:Ljava/io/File;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$700(Lcom/yanhua/femv2/activity/FileManagerActivity;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p2, p3}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$800(Lcom/yanhua/femv2/activity/FileManagerActivity;Ljava/io/File;Ljava/lang/String;)V

    goto :goto_0

    .line 217
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$2;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    const p2, 0x7f100118

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/activity/FileManagerActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
