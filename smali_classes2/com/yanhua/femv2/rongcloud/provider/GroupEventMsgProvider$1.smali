.class Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider$1;
.super Ljava/lang/Object;
.source "GroupEventMsgProvider.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider;->bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider;

.field final synthetic val$eventMessage:Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;

.field final synthetic val$eventStmt:Ljava/lang/String;

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider;Landroid/view/View;Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;Ljava/lang/String;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider$1;->this$0:Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider;

    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider$1;->val$view:Landroid/view/View;

    iput-object p3, p0, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider$1;->val$eventMessage:Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;

    iput-object p4, p0, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider$1;->val$eventStmt:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 58
    new-instance p1, Landroid/content/Intent;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider$1;->val$view:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/yanhua/femv2/activity/tech/GroupManageLimitDetail;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 59
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider$1;->val$eventMessage:Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;

    invoke-virtual {v0}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->getAdminName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "admin_name"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 60
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider$1;->val$eventMessage:Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;

    invoke-virtual {v0}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->getAdminId()I

    move-result v0

    const-string v1, "admin_id"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 61
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider$1;->val$eventMessage:Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;

    invoke-virtual {v0}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->getAdminIcon()Ljava/lang/String;

    move-result-object v0

    const-string v1, "admin_ico"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 62
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider$1;->val$eventStmt:Ljava/lang/String;

    const-string v1, "event_stmt"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 63
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider$1;->val$eventMessage:Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;

    invoke-virtual {v0}, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;->getReason()Ljava/lang/String;

    move-result-object v0

    const-string v1, "reason_stmt"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 64
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider$1;->val$view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
