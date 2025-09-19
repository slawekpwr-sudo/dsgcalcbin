.class Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$2;
.super Ljava/lang/Object;
.source "GroupMemberListActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 101
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->access$000(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;)Lcom/yanhua/femv2/adapter/FriendListAdapter;

    move-result-object p2

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/yanhua/femv2/adapter/FriendListAdapter;->filterData(Ljava/lang/String;)I

    return-void
.end method
