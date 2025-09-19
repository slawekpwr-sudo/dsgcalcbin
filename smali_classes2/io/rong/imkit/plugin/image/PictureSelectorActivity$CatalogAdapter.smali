.class Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;
.super Landroid/widget/BaseAdapter;
.source "PictureSelectorActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/plugin/image/PictureSelectorActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CatalogAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private mInflater:Landroid/view/LayoutInflater;

.field final synthetic this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;


# direct methods
.method public constructor <init>(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)V
    .locals 0

    .line 588
    iput-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 589
    invoke-virtual {p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;->mInflater:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 594
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$200(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 11

    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 612
    iget-object p2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;->mInflater:Landroid/view/LayoutInflater;

    sget v1, Lio/rong/imkit/R$layout;->rc_picsel_catalog_listview:I

    invoke-virtual {p2, v1, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 613
    new-instance p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$ViewHolder;

    const/4 v1, 0x0

    invoke-direct {p3, p0, v1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$ViewHolder;-><init>(Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;Lio/rong/imkit/plugin/image/PictureSelectorActivity$1;)V

    .line 614
    sget v1, Lio/rong/imkit/R$id;->image:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$ViewHolder;->image:Landroid/widget/ImageView;

    .line 615
    sget v1, Lio/rong/imkit/R$id;->name:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$ViewHolder;->name:Landroid/widget/TextView;

    .line 616
    sget v1, Lio/rong/imkit/R$id;->number:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$ViewHolder;->number:Landroid/widget/TextView;

    .line 617
    sget v1, Lio/rong/imkit/R$id;->selected:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$ViewHolder;->selected:Landroid/widget/ImageView;

    .line 618
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 620
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$ViewHolder;

    .line 623
    :goto_0
    iget-object v1, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$ViewHolder;->image:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 624
    iget-object v1, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$ViewHolder;->image:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 625
    invoke-static {}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->getInstance()Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    move-result-object v2

    invoke-virtual {v2, v1}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->removePathFromShowlist(Ljava/lang/String;)V

    :cond_1
    const/4 v1, 0x1

    if-nez p1, :cond_4

    .line 633
    iget-object v2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v2}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$200(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    if-nez v2, :cond_2

    .line 634
    iget-object p1, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$ViewHolder;->image:Landroid/widget/ImageView;

    sget v2, Lio/rong/imkit/R$drawable;->rc_picsel_empty_pic:I

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    .line 636
    :cond_2
    iget-object v2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v2}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$200(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/util/Map;

    move-result-object v2

    iget-object v3, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v3}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$500(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    iget-object v4, v2, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->uri:Ljava/lang/String;

    .line 637
    invoke-static {}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->getInstance()Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    move-result-object v2

    invoke-virtual {v2, v4}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->addPathToShowlist(Ljava/lang/String;)V

    .line 638
    iget-object v2, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$ViewHolder;->image:Landroid/widget/ImageView;

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 639
    invoke-static {}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->getInstance()Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    move-result-object v3

    iget-object v2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v2}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$1200(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)I

    move-result v5

    iget-object v2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v2}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$1300(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)I

    move-result v6

    new-instance v7, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$1;

    invoke-direct {v7, p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$1;-><init>(Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;)V

    new-array v8, v1, [Ljava/lang/Object;

    .line 652
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v8, v0

    .line 639
    invoke-virtual/range {v3 .. v8}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->getBitmap(Ljava/lang/String;IILio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$ILoadImageCallback;[Ljava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 654
    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v3, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-virtual {v3}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-direct {v2, v3, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 655
    iget-object p1, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$ViewHolder;->image:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 657
    :cond_3
    iget-object p1, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$ViewHolder;->image:Landroid/widget/ImageView;

    sget v2, Lio/rong/imkit/R$drawable;->rc_grid_image_default:I

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 660
    :goto_1
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-virtual {p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v2, Lio/rong/imkit/R$string;->rc_picsel_catalog_allpic:I

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 661
    iget-object v2, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$ViewHolder;->number:Landroid/widget/TextView;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 662
    iget-object v2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v2}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$000(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    goto/16 :goto_3

    .line 664
    :cond_4
    iget-object v2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v2}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$200(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/util/Map;

    move-result-object v2

    iget-object v3, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v3}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$500(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/util/List;

    move-result-object v3

    add-int/lit8 v4, p1, -0x1

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    iget-object v6, v2, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->uri:Ljava/lang/String;

    .line 665
    iget-object v2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v2}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$500(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 666
    iget-object v3, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v3}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$200(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/util/Map;

    move-result-object v3

    iget-object v5, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v5}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$500(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    .line 667
    iget-object v4, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$ViewHolder;->number:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 668
    iget-object v4, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v4}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$000(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 670
    invoke-static {}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->getInstance()Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    move-result-object v5

    invoke-virtual {v5, v6}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->addPathToShowlist(Ljava/lang/String;)V

    .line 671
    iget-object v5, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$ViewHolder;->image:Landroid/widget/ImageView;

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 672
    invoke-static {}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->getInstance()Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    move-result-object v5

    iget-object v7, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v7}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$1200(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)I

    move-result v7

    iget-object v8, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v8}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$1300(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)I

    move-result v8

    new-instance v9, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$2;

    invoke-direct {v9, p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$2;-><init>(Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;)V

    new-array v10, v1, [Ljava/lang/Object;

    .line 685
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v10, v0

    .line 672
    invoke-virtual/range {v5 .. v10}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->getBitmap(Ljava/lang/String;IILio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$ILoadImageCallback;[Ljava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 687
    new-instance v5, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v6, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-virtual {v6}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-direct {v5, v6, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 688
    iget-object p1, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$ViewHolder;->image:Landroid/widget/ImageView;

    invoke-virtual {p1, v5}, Landroid/widget/ImageView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2

    .line 690
    :cond_5
    iget-object p1, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$ViewHolder;->image:Landroid/widget/ImageView;

    sget v5, Lio/rong/imkit/R$drawable;->rc_grid_image_default:I

    invoke-virtual {p1, v5}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    :goto_2
    move-object p1, v2

    move v2, v4

    .line 693
    :goto_3
    iget-object v4, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$ViewHolder;->name:Landroid/widget/TextView;

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 694
    iget-object p1, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$ViewHolder;->number:Landroid/widget/TextView;

    iget-object v4, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-virtual {v4}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lio/rong/imkit/R$string;->rc_picsel_catalog_number:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v0

    invoke-static {v4, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 695
    iget-object p1, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter$ViewHolder;->selected:Landroid/widget/ImageView;

    if-eqz v2, :cond_6

    goto :goto_4

    :cond_6
    const/4 v0, 0x4

    :goto_4
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-object p2
.end method
