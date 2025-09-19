.class Lio/rong/imkit/widget/AutoRefreshListView$2;
.super Ljava/lang/Object;
.source "AutoRefreshListView.java"

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/widget/AutoRefreshListView;->initRefreshListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/widget/AutoRefreshListView;


# direct methods
.method constructor <init>(Lio/rong/imkit/widget/AutoRefreshListView;)V
    .locals 0

    .line 117
    iput-object p1, p0, Lio/rong/imkit/widget/AutoRefreshListView$2;->this$0:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 0

    return-void
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 2

    if-nez p2, :cond_3

    .line 120
    iget-object p1, p0, Lio/rong/imkit/widget/AutoRefreshListView$2;->this$0:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-static {p1}, Lio/rong/imkit/widget/AutoRefreshListView;->access$100(Lio/rong/imkit/widget/AutoRefreshListView;)Lio/rong/imkit/widget/AutoRefreshListView$State;

    move-result-object p1

    sget-object p2, Lio/rong/imkit/widget/AutoRefreshListView$State;->RESET:Lio/rong/imkit/widget/AutoRefreshListView$State;

    if-ne p1, p2, :cond_3

    .line 121
    iget-object p1, p0, Lio/rong/imkit/widget/AutoRefreshListView$2;->this$0:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {p1}, Lio/rong/imkit/widget/AutoRefreshListView;->getFirstVisiblePosition()I

    move-result p1

    iget-object p2, p0, Lio/rong/imkit/widget/AutoRefreshListView$2;->this$0:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {p2}, Lio/rong/imkit/widget/AutoRefreshListView;->getHeaderViewsCount()I

    move-result p2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ge p1, p2, :cond_0

    iget-object p1, p0, Lio/rong/imkit/widget/AutoRefreshListView$2;->this$0:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {p1}, Lio/rong/imkit/widget/AutoRefreshListView;->getCount()I

    move-result p1

    iget-object p2, p0, Lio/rong/imkit/widget/AutoRefreshListView$2;->this$0:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {p2}, Lio/rong/imkit/widget/AutoRefreshListView;->getHeaderViewsCount()I

    move-result p2

    if-le p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    .line 123
    iget-object p1, p0, Lio/rong/imkit/widget/AutoRefreshListView$2;->this$0:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-static {p1, v1, v0}, Lio/rong/imkit/widget/AutoRefreshListView;->access$200(Lio/rong/imkit/widget/AutoRefreshListView;ZZ)V

    goto :goto_2

    .line 125
    :cond_1
    iget-object p1, p0, Lio/rong/imkit/widget/AutoRefreshListView$2;->this$0:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {p1}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result p1

    iget-object p2, p0, Lio/rong/imkit/widget/AutoRefreshListView$2;->this$0:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {p2}, Lio/rong/imkit/widget/AutoRefreshListView;->getCount()I

    move-result p2

    sub-int/2addr p2, v1

    if-lt p1, p2, :cond_2

    const/4 p1, 0x1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    if-eqz p1, :cond_3

    .line 127
    iget-object p1, p0, Lio/rong/imkit/widget/AutoRefreshListView$2;->this$0:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-static {p1, v0, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->access$200(Lio/rong/imkit/widget/AutoRefreshListView;ZZ)V

    :cond_3
    :goto_2
    return-void
.end method
