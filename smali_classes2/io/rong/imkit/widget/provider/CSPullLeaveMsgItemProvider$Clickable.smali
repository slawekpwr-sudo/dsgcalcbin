.class Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider$Clickable;
.super Landroid/text/style/ClickableSpan;
.source "CSPullLeaveMsgItemProvider.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Clickable"
.end annotation


# instance fields
.field private final mListener:Landroid/view/View$OnClickListener;

.field final synthetic this$0:Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider;


# direct methods
.method public constructor <init>(Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider;Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider$Clickable;->this$0:Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider;

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    .line 127
    iput-object p2, p0, Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider$Clickable;->mListener:Landroid/view/View$OnClickListener;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 132
    iget-object v0, p0, Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider$Clickable;->mListener:Landroid/view/View$OnClickListener;

    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void
.end method
