.class Lcom/yanhua/femv2/activity/tech/NewFriendActivity$4;
.super Ljava/lang/Object;
.source "NewFriendActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->onRejectFriend(Lcom/yanhua/femv2/model/tech/TechInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/NewFriendActivity;

.field final synthetic val$friend:Lcom/yanhua/femv2/model/tech/TechInfo;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/NewFriendActivity;Lcom/yanhua/femv2/model/tech/TechInfo;)V
    .locals 0

    .line 269
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/NewFriendActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$4;->val$friend:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 1

    .line 280
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/NewFriendActivity;

    const v0, 0x7f1003c2

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 3

    .line 272
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/NewFriendActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$4;->val$friend:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertUserRelation(III)J

    .line 273
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/NewFriendActivity;

    const v0, 0x7f1003c3

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 274
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/NewFriendActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mFriendInfoList:Ljava/util/List;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$4;->val$friend:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-interface {p1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 275
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/NewFriendActivity;

    iget-object v0, p1, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mFilter:Lcom/yanhua/femv2/ui/SearchEditText;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/SearchEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->access$000(Lcom/yanhua/femv2/activity/tech/NewFriendActivity;Ljava/lang/String;)V

    return-void
.end method
