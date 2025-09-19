.class Lcom/yanhua/femv2/activity/tech/TranslateActivity$4;
.super Ljava/lang/Object;
.source "TranslateActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/TranslateActivity;->showSendImgDialog(Lcom/yanhua/femv2/model/tech/TranslateInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

.field final synthetic val$info:Lcom/yanhua/femv2/model/tech/TranslateInfo;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/TranslateActivity;Lcom/yanhua/femv2/model/tech/TranslateInfo;)V
    .locals 0

    .line 295
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$4;->val$info:Lcom/yanhua/femv2/model/tech/TranslateInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9

    .line 298
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->imgDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->cancel()V

    .line 299
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->temp:Lio/rong/message/ImageMessage;

    invoke-virtual {p1}, Lio/rong/message/ImageMessage;->getThumUri()Landroid/net/Uri;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->temp:Lio/rong/message/ImageMessage;

    invoke-virtual {v0}, Lio/rong/message/ImageMessage;->getLocalUri()Landroid/net/Uri;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lio/rong/message/ImageMessage;->obtain(Landroid/net/Uri;Landroid/net/Uri;Z)Lio/rong/message/ImageMessage;

    move-result-object v5

    .line 300
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v2

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$4;->val$info:Lcom/yanhua/femv2/model/tech/TranslateInfo;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TranslateInfo;->getUid()Ljava/lang/String;

    move-result-object v4

    new-instance v8, Lcom/yanhua/femv2/activity/tech/TranslateActivity$4$1;

    invoke-direct {v8, p0}, Lcom/yanhua/femv2/activity/tech/TranslateActivity$4$1;-><init>(Lcom/yanhua/femv2/activity/tech/TranslateActivity$4;)V

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v8}, Lio/rong/imkit/RongIM;->sendImageMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/RongIMClient$SendImageMessageCallback;)V

    return-void
.end method
