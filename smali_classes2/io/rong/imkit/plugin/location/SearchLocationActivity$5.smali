.class Lio/rong/imkit/plugin/location/SearchLocationActivity$5;
.super Ljava/lang/Object;
.source "SearchLocationActivity.java"

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/plugin/location/SearchLocationActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;


# direct methods
.method constructor <init>(Lio/rong/imkit/plugin/location/SearchLocationActivity;)V
    .locals 0

    .line 119
    iput-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$5;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 0

    if-eqz p2, :cond_0

    add-int/2addr p2, p3

    if-ne p2, p4, :cond_0

    .line 128
    iget-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$5;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$400(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Landroid/widget/ListView;

    move-result-object p1

    iget-object p2, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$5;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-static {p2}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$400(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Landroid/widget/ListView;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/ListView;->getChildCount()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    invoke-virtual {p1, p2}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 129
    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result p1

    iget-object p2, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$5;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-static {p2}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$400(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Landroid/widget/ListView;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/ListView;->getHeight()I

    move-result p2

    if-ne p1, p2, :cond_0

    .line 130
    iget-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$5;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$000(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$500(Lio/rong/imkit/plugin/location/SearchLocationActivity;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 0

    return-void
.end method
