.class Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$4;
.super Ljava/lang/Object;
.source "FriendInfoActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

.field final synthetic val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;Lcom/yanhua/femv2/model/tech/LoginInfo;)V
    .locals 0

    .line 306
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$4;->val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 2

    .line 321
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$000(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)V

    .line 322
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$400(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    const v1, 0x7f100041

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 3

    .line 309
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$000(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)V

    .line 310
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mSendBtn:Landroid/widget/Button;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    const v1, 0x7f100410

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 311
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mSendBtn:Landroid/widget/Button;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 312
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$400(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    const v1, 0x7f100042

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 314
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->mMoreTv:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 315
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$100(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)Lcom/yanhua/femv2/model/tech/TechInfo;

    move-result-object p1

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/model/tech/TechInfo;->setRelation(I)V

    .line 316
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$4;->val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$200(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)I

    move-result v1

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-static {v2}, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->access$100(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)Lcom/yanhua/femv2/model/tech/TechInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo;->getRelation()I

    move-result v2

    invoke-virtual {p1, v0, v1, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertUserRelation(III)J

    return-void
.end method
