.class Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$2;
.super Ljava/lang/Object;
.source "RealTimeLocationMessageProvider.java"

# interfaces
.implements Lio/rong/imkit/utilities/OptionsPopupDialog$OnOptionsItemClickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider;->onItemLongClick(Landroid/view/View;ILio/rong/imlib/location/message/RealTimeLocationStartMessage;Lio/rong/imkit/model/UIMessage;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider;

.field final synthetic val$message:Lio/rong/imkit/model/UIMessage;


# direct methods
.method constructor <init>(Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$2;->this$0:Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider;

    iput-object p2, p0, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$2;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOptionsItemClicked(I)V
    .locals 3

    if-nez p1, :cond_0

    .line 119
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    iget-object v2, p0, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$2;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v2}, Lio/rong/imkit/model/UIMessage;->getMessageId()I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lio/rong/imkit/RongIM;->deleteMessages([ILio/rong/imlib/RongIMClient$ResultCallback;)V

    :cond_0
    return-void
.end method
