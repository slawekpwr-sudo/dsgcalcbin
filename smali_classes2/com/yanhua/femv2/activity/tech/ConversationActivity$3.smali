.class Lcom/yanhua/femv2/activity/tech/ConversationActivity$3;
.super Ljava/lang/Object;
.source "ConversationActivity.java"

# interfaces
.implements Lio/rong/imlib/IRongCallback$ISendMessageCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/ConversationActivity;->resendMsg(Lio/rong/imlib/model/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)V
    .locals 0

    .line 223
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttached(Lio/rong/imlib/model/Message;)V
    .locals 0

    return-void
.end method

.method public onError(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    .line 238
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    const p2, 0x7f100552

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 1

    .line 232
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    const v0, 0x7f100568

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
