.class Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;
.super Landroid/widget/BaseAdapter;
.source "PictureSelectorActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/plugin/image/PictureSelectorActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "GridViewAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private mInflater:Landroid/view/LayoutInflater;

.field final synthetic this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;


# direct methods
.method public constructor <init>(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)V
    .locals 0

    .line 455
    iput-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 456
    invoke-virtual {p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->mInflater:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 4

    .line 462
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$000(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 463
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$200(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 464
    iget-object v3, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v3}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$200(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v1, v2

    goto :goto_0

    .line 467
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$200(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v2}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$000(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/2addr v1, v0

    :cond_1
    return v1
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
    .locals 10

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 486
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->mInflater:Landroid/view/LayoutInflater;

    sget p2, Lio/rong/imkit/R$layout;->rc_picsel_grid_camera:I

    invoke-virtual {p1, p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 487
    sget p2, Lio/rong/imkit/R$id;->camera_mask:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    .line 488
    new-instance p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$1;

    invoke-direct {p3, p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$1;-><init>(Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1

    .line 503
    :cond_0
    iget-object v1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$000(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 504
    iget-object v1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$100(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/util/List;

    move-result-object v1

    add-int/lit8 v2, p1, -0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    goto :goto_0

    .line 506
    :cond_1
    iget-object v1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$000(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v3, p1, -0x1

    invoke-static {v1, v2, v3}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$1000(Lio/rong/imkit/plugin/image/PictureSelectorActivity;Ljava/lang/String;I)Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    move-result-object v1

    :goto_0
    if-eqz p2, :cond_3

    .line 511
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_2

    goto :goto_1

    .line 519
    :cond_2
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;

    goto :goto_2

    .line 512
    :cond_3
    :goto_1
    iget-object p2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->mInflater:Landroid/view/LayoutInflater;

    sget v2, Lio/rong/imkit/R$layout;->rc_picsel_grid_item:I

    invoke-virtual {p2, v2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 513
    new-instance p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;

    const/4 v2, 0x0

    invoke-direct {p3, p0, v2}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;-><init>(Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;Lio/rong/imkit/plugin/image/PictureSelectorActivity$1;)V

    .line 514
    sget v2, Lio/rong/imkit/R$id;->image:I

    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;->image:Landroid/widget/ImageView;

    .line 515
    sget v2, Lio/rong/imkit/R$id;->mask:I

    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;->mask:Landroid/view/View;

    .line 516
    sget v2, Lio/rong/imkit/R$id;->checkbox:I

    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/plugin/image/PictureSelectorActivity$SelectBox;

    iput-object v2, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;->checkBox:Lio/rong/imkit/plugin/image/PictureSelectorActivity$SelectBox;

    .line 517
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 522
    :goto_2
    iget-object v2, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;->image:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 523
    iget-object v2, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;->image:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 524
    invoke-static {}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->getInstance()Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    move-result-object v3

    invoke-virtual {v3, v2}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->removePathFromShowlist(Ljava/lang/String;)V

    .line 527
    :cond_4
    iget-object v5, v1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->uri:Ljava/lang/String;

    .line 528
    invoke-static {}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->getInstance()Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    move-result-object v2

    invoke-virtual {v2, v5}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->addPathToShowlist(Ljava/lang/String;)V

    .line 529
    iget-object v2, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;->image:Landroid/widget/ImageView;

    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 530
    invoke-static {}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->getInstance()Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    move-result-object v4

    iget-object v2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v2}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$1200(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)I

    move-result v6

    iget-object v2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v2}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$1300(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)I

    move-result v7

    new-instance v8, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$2;

    invoke-direct {v8, p0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$2;-><init>(Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;)V

    const/4 v2, 0x1

    new-array v9, v2, [Ljava/lang/Object;

    .line 541
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v9, v0

    .line 530
    invoke-virtual/range {v4 .. v9}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->getBitmap(Ljava/lang/String;IILio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$ILoadImageCallback;[Ljava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 543
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-virtual {v2}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-direct {v0, v2, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 544
    iget-object p1, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;->image:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_3

    .line 546
    :cond_5
    iget-object p1, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;->image:Landroid/widget/ImageView;

    sget v0, Lio/rong/imkit/R$drawable;->rc_grid_image_default:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 549
    :goto_3
    iget-object p1, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;->checkBox:Lio/rong/imkit/plugin/image/PictureSelectorActivity$SelectBox;

    iget-boolean v0, v1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->selected:Z

    invoke-virtual {p1, v0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$SelectBox;->setChecked(Z)V

    .line 550
    iget-object p1, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;->checkBox:Lio/rong/imkit/plugin/image/PictureSelectorActivity$SelectBox;

    new-instance v0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$3;

    invoke-direct {v0, p0, p3, v1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$3;-><init>(Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;)V

    invoke-virtual {p1, v0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$SelectBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 568
    iget-boolean p1, v1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->selected:Z

    if-eqz p1, :cond_6

    .line 569
    iget-object p1, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;->mask:Landroid/view/View;

    iget-object p3, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-virtual {p3}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lio/rong/imkit/R$color;->rc_picsel_grid_mask_pressed:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p3

    invoke-virtual {p1, p3}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_4

    .line 571
    :cond_6
    iget-object p1, p3, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;->mask:Landroid/view/View;

    iget-object p3, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-virtual {p3}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lio/rong/imkit/R$drawable;->rc_sp_grid_mask:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :goto_4
    return-object p2
.end method
