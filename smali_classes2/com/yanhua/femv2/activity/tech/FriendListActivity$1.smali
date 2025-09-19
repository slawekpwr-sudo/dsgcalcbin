.class Lcom/yanhua/femv2/activity/tech/FriendListActivity$1;
.super Ljava/lang/Object;
.source "FriendListActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/FriendListActivity;->loadData()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/FriendListActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/FriendListActivity;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/FriendListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;Z)V
    .locals 0

    if-eqz p2, :cond_1

    .line 95
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/FriendListActivity;

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const p1, 0x7f10020c

    invoke-virtual {p2, p1}, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-static {p2, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Z)V
    .locals 0

    .line 89
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/FriendListActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->access$000(Lcom/yanhua/femv2/activity/tech/FriendListActivity;)Lcom/yanhua/femv2/adapter/FriendListAdapter;

    move-result-object p2

    check-cast p1, Ljava/util/Map;

    invoke-virtual {p2, p1}, Lcom/yanhua/femv2/adapter/FriendListAdapter;->setData(Ljava/util/Map;)V

    return-void
.end method
