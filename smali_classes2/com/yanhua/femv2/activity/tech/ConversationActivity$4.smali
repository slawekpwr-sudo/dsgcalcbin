.class Lcom/yanhua/femv2/activity/tech/ConversationActivity$4;
.super Ljava/lang/Object;
.source "ConversationActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/ConversationActivity;->initView()V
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

    .line 267
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;Z)V
    .locals 0

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Z)V
    .locals 2

    .line 270
    invoke-static {}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$100()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$200(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)Ljava/lang/String;

    move-result-object v0

    check-cast p1, Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/activity/tech/ConversationActivity$4$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity$4$1;-><init>(Lcom/yanhua/femv2/activity/tech/ConversationActivity$4;)V

    invoke-static {p2, v0, p1, v1}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->joinGroup(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V

    return-void
.end method
