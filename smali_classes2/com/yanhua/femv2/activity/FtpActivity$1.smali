.class Lcom/yanhua/femv2/activity/FtpActivity$1;
.super Ljava/lang/Object;
.source "FtpActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/FtpActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/FtpActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/FtpActivity;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity$1;->this$0:Lcom/yanhua/femv2/activity/FtpActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 60
    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 61
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FtpActivity$1;->this$0:Lcom/yanhua/femv2/activity/FtpActivity;

    invoke-static {v0, v0, p1}, Lcom/yanhua/femv2/activity/FtpActivity;->access$000(Lcom/yanhua/femv2/activity/FtpActivity;Landroid/content/Context;Ljava/lang/String;)V

    .line 62
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity$1;->this$0:Lcom/yanhua/femv2/activity/FtpActivity;

    const v0, 0x7f10018b

    .line 63
    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/FtpActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 62
    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method
