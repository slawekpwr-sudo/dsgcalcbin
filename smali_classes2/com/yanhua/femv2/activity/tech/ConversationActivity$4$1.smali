.class Lcom/yanhua/femv2/activity/tech/ConversationActivity$4$1;
.super Ljava/lang/Object;
.source "ConversationActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/ConversationActivity$4;->onSuccess(Ljava/lang/Object;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/tech/ConversationActivity$4;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/ConversationActivity$4;)V
    .locals 0

    .line 270
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/tech/ConversationActivity$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public failed(Ljava/lang/Object;)V
    .locals 1

    .line 278
    invoke-static {}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Join group failed."

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public success(Ljava/lang/Object;)V
    .locals 1

    .line 273
    invoke-static {}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Join group success."

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
