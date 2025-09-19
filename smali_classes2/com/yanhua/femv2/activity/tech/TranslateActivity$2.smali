.class Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;
.super Ljava/lang/Object;
.source "TranslateActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/TranslateActivity;->showMultiSelectSendDialog(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

.field final synthetic val$infos:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/TranslateActivity;Ljava/util/List;)V
    .locals 0

    .line 224
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;->val$infos:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9

    .line 227
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->multiDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->cancel()V

    .line 228
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->access$000(Lcom/yanhua/femv2/activity/tech/TranslateActivity;)V

    .line 229
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->temp:Lio/rong/message/ImageMessage;

    invoke-virtual {p1}, Lio/rong/message/ImageMessage;->getThumUri()Landroid/net/Uri;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->temp:Lio/rong/message/ImageMessage;

    invoke-virtual {v0}, Lio/rong/message/ImageMessage;->getLocalUri()Landroid/net/Uri;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lio/rong/message/ImageMessage;->obtain(Landroid/net/Uri;Landroid/net/Uri;Z)Lio/rong/message/ImageMessage;

    move-result-object p1

    .line 230
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;->val$infos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/tech/TranslateInfo;

    .line 231
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v2

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/TranslateInfo;->getUid()Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2$1;

    invoke-direct {v8, p0}, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2$1;-><init>(Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;)V

    move-object v5, p1

    invoke-virtual/range {v2 .. v8}, Lio/rong/imkit/RongIM;->sendImageMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/RongIMClient$SendImageMessageCallback;)V

    goto :goto_0

    :cond_0
    return-void
.end method
