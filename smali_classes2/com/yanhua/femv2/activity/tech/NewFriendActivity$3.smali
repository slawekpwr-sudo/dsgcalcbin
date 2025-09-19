.class Lcom/yanhua/femv2/activity/tech/NewFriendActivity$3;
.super Ljava/lang/Object;
.source "NewFriendActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->onAcceptFriend(Lcom/yanhua/femv2/model/tech/TechInfo;)V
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

    .line 249
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/NewFriendActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$3;->val$friend:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 1

    .line 259
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/NewFriendActivity;

    const v0, 0x7f100041

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 1

    .line 252
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/NewFriendActivity;

    const v0, 0x7f100042

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 253
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/NewFriendActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mFriendInfoList:Ljava/util/List;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$3;->val$friend:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-interface {p1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 254
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/NewFriendActivity;

    iget-object v0, p1, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->mFilter:Lcom/yanhua/femv2/ui/SearchEditText;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/SearchEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->access$000(Lcom/yanhua/femv2/activity/tech/NewFriendActivity;Ljava/lang/String;)V

    return-void
.end method
