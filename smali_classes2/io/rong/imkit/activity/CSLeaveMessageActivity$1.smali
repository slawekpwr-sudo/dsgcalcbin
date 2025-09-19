.class Lio/rong/imkit/activity/CSLeaveMessageActivity$1;
.super Ljava/lang/Object;
.source "CSLeaveMessageActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/activity/CSLeaveMessageActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/activity/CSLeaveMessageActivity;


# direct methods
.method constructor <init>(Lio/rong/imkit/activity/CSLeaveMessageActivity;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity$1;->this$0:Lio/rong/imkit/activity/CSLeaveMessageActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 67
    iget-object p1, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity$1;->this$0:Lio/rong/imkit/activity/CSLeaveMessageActivity;

    invoke-virtual {p1}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->isContentValid()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 68
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 69
    iget-object v0, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity$1;->this$0:Lio/rong/imkit/activity/CSLeaveMessageActivity;

    invoke-static {v0}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->access$000(Lio/rong/imkit/activity/CSLeaveMessageActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    .line 70
    invoke-virtual {v1}, Landroid/widget/EditText;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 71
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 74
    :cond_0
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity$1;->this$0:Lio/rong/imkit/activity/CSLeaveMessageActivity;

    invoke-static {v1}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->access$100(Lio/rong/imkit/activity/CSLeaveMessageActivity;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lio/rong/imkit/activity/CSLeaveMessageActivity$1$1;

    invoke-direct {v2, p0}, Lio/rong/imkit/activity/CSLeaveMessageActivity$1$1;-><init>(Lio/rong/imkit/activity/CSLeaveMessageActivity$1;)V

    invoke-virtual {v0, v1, p1, v2}, Lio/rong/imlib/RongIMClient;->leaveMessageCustomService(Ljava/lang/String;Ljava/util/Map;Lio/rong/imlib/RongIMClient$OperationCallback;)V

    :cond_1
    return-void
.end method
