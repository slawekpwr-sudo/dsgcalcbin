.class Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$1;
.super Ljava/lang/Object;
.source "RealTimeLocationMessageProvider.java"

# interfaces
.implements Lio/rong/imkit/utilities/PromptPopupDialog$OnPromptButtonClickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider;->onItemClick(Landroid/view/View;ILio/rong/imlib/location/message/RealTimeLocationStartMessage;Lio/rong/imkit/model/UIMessage;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider;

.field final synthetic val$message:Lio/rong/imkit/model/UIMessage;

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider;Landroid/view/View;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$1;->this$0:Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider;

    iput-object p2, p0, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$1;->val$view:Landroid/view/View;

    iput-object p3, p0, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$1;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPositiveButtonClicked()V
    .locals 3

    .line 76
    iget-object v0, p0, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$1;->this$0:Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider;

    iget-object v1, p0, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$1;->val$view:Landroid/view/View;

    iget-object v2, p0, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$1;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-static {v0, v1, v2}, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider;->access$100(Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider;Landroid/view/View;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method
