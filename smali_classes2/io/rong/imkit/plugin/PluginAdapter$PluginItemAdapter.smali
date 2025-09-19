.class Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;
.super Landroid/widget/BaseAdapter;
.source "PluginAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/plugin/PluginAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PluginItemAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field count:I

.field index:I

.field final synthetic this$0:Lio/rong/imkit/plugin/PluginAdapter;


# direct methods
.method public constructor <init>(Lio/rong/imkit/plugin/PluginAdapter;II)V
    .locals 0

    .line 224
    iput-object p1, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;->this$0:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 225
    invoke-static {p1}, Lio/rong/imkit/plugin/PluginAdapter;->access$300(Lio/rong/imkit/plugin/PluginAdapter;)I

    move-result p1

    sub-int/2addr p3, p2

    invoke-static {p1, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;->count:I

    .line 226
    iput p2, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;->index:I

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 231
    iget v0, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;->count:I

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    .line 246
    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p3

    if-nez p2, :cond_0

    .line 249
    new-instance p2, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter$ViewHolder;

    invoke-direct {p2, p0}, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter$ViewHolder;-><init>(Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;)V

    .line 250
    iget-object v0, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;->this$0:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-static {v0}, Lio/rong/imkit/plugin/PluginAdapter;->access$200(Lio/rong/imkit/plugin/PluginAdapter;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$layout;->rc_ext_plugin_item:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 251
    sget v1, Lio/rong/imkit/R$id;->rc_ext_plugin_icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p2, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    .line 252
    sget v1, Lio/rong/imkit/R$id;->rc_ext_plugin_title:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p2, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter$ViewHolder;->textView:Landroid/widget/TextView;

    .line 253
    invoke-virtual {v0, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    move-object p2, v0

    .line 255
    :cond_0
    new-instance v0, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter$1;

    invoke-direct {v0, p0, p1}, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter$1;-><init>(Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;I)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 262
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter$ViewHolder;

    .line 263
    iget-object v1, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;->this$0:Lio/rong/imkit/plugin/PluginAdapter;

    invoke-static {v1}, Lio/rong/imkit/plugin/PluginAdapter;->access$400(Lio/rong/imkit/plugin/PluginAdapter;)Ljava/util/List;

    move-result-object v1

    iget v2, p0, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter;->index:I

    add-int/2addr p1, v2

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/plugin/IPluginModule;

    .line 264
    iget-object v1, v0, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    invoke-interface {p1, p3}, Lio/rong/imkit/plugin/IPluginModule;->obtainDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 265
    iget-object v0, v0, Lio/rong/imkit/plugin/PluginAdapter$PluginItemAdapter$ViewHolder;->textView:Landroid/widget/TextView;

    invoke-interface {p1, p3}, Lio/rong/imkit/plugin/IPluginModule;->obtainTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method
