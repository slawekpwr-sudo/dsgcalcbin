.class Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;
.super Landroid/support/v4/view/PagerAdapter;
.source "PluginAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/plugin/PluginAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PluginPagerAdapter"
.end annotation


# instance fields
.field items:I

.field pages:I

.field final synthetic this$0:Lio/rong/imkit/plugin/PluginAdapter;


# direct methods
.method public constructor <init>(Lio/rong/imkit/plugin/PluginAdapter;II)V
    .locals 0

    .line 172
    iput-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;->this$0:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-direct {p0}, Landroid/support/v4/view/PagerAdapter;-><init>()V

    .line 173
    iput p2, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;->pages:I

    .line 174
    iput p3, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;->items:I

    return-void
.end method


# virtual methods
.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 202
    check-cast p3, Landroid/view/View;

    .line 203
    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 192
    iget v0, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;->pages:I

    return v0
.end method

.method public getItemPosition(Ljava/lang/Object;)I
    .locals 0

    const/4 p1, -0x2

    return p1
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 4

    .line 179
    iget-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;->this$0:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-static {v0}, Lio/rong/imkit/plugin/PluginAdapter;->access$200(Lio/rong/imkit/plugin/PluginAdapter;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$layout;->rc_ext_plugin_grid_view:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/GridView;

    .line 180
    new-instance v1, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;

    iget-object v2, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;->this$0:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-static {v2}, Lio/rong/imkit/plugin/PluginAdapter;->access$300(Lio/rong/imkit/plugin/PluginAdapter;)I

    move-result v3

    mul-int p2, p2, v3

    iget v3, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;->items:I

    invoke-direct {v1, v2, p2, v3}, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;-><init>(Lio/rong/imkit/plugin/PluginAdapter;II)V

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 181
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public setItems(I)V
    .locals 0

    .line 211
    iput p1, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;->items:I

    return-void
.end method

.method public setPages(I)V
    .locals 0

    .line 207
    iput p1, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginPagerAdapter;->pages:I

    return-void
.end method
