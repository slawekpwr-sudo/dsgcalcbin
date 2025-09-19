.class Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity$1;
.super Ljava/lang/Object;
.source "CreateGroupMemberActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->loadData()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;Z)V
    .locals 0

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Z)V
    .locals 0

    .line 90
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;

    check-cast p1, Ljava/util/List;

    invoke-virtual {p2, p1}, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->showMemberList(Ljava/util/List;)V

    return-void
.end method
