.class Lcom/yanhua/femv2/activity/tech/ConversationActivity$1;
.super Ljava/lang/Object;
.source "ConversationActivity.java"

# interfaces
.implements Lio/rong/imlib/IRongCallback$ISendMessageCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/ConversationActivity;->onActivityResult(IILandroid/content/Intent;)V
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

    .line 162
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttached(Lio/rong/imlib/model/Message;)V
    .locals 1

    .line 166
    invoke-static {}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, "\u6d88\u606f\u672c\u5730\u6570\u636e\u5e93\u5b58\u50a8\u6210\u529f\u7684\u56de\u8c03"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onError(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    .line 178
    invoke-static {}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u6d88\u606f\u53d1\u9001\u5931\u8d25\u7684\u56de\u8c03"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 1

    .line 172
    invoke-static {}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, "\u6d88\u606f\u901a\u8fc7\u7f51\u7edc\u53d1\u9001\u6210\u529f\u7684\u56de\u8c03"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
