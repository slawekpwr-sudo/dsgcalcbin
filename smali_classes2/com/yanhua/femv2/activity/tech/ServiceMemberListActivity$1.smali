.class Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity$1;
.super Ljava/lang/Object;
.source "ServiceMemberListActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->initSalesmenData()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 96
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;

    const p2, 0x7f1001a1

    .line 97
    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 96
    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Z)V
    .locals 0

    .line 88
    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_0

    .line 90
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;

    invoke-static {p2, p1}, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->access$000(Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;Ljava/util/List;)V

    :cond_0
    return-void
.end method
