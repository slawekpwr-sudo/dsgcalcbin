.class Lcom/yanhua/femv2/activity/UserFileActivity$1;
.super Ljava/lang/Object;
.source "UserFileActivity.java"

# interfaces
.implements Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/UserFileActivity;->onClickRightImgView(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/UserFileActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/UserFileActivity;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UserFileActivity$1;->this$0:Lcom/yanhua/femv2/activity/UserFileActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOptionMenuClick(ILme/kareluo/ui/OptionMenu;)Z
    .locals 2

    const/4 p2, 0x1

    if-eqz p1, :cond_1

    if-eq p1, p2, :cond_0

    goto :goto_0

    .line 105
    :cond_0
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/UserFileActivity$1;->this$0:Lcom/yanhua/femv2/activity/UserFileActivity;

    const-class v1, Lcom/yanhua/femv2/activity/FtpActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 106
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UserFileActivity$1;->this$0:Lcom/yanhua/femv2/activity/UserFileActivity;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/activity/UserFileActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 102
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UserFileActivity$1;->this$0:Lcom/yanhua/femv2/activity/UserFileActivity;

    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/UserFileActivity;->access$000(Lcom/yanhua/femv2/activity/UserFileActivity;Ljava/lang/String;)V

    :goto_0
    return p2
.end method
