.class Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;
.super Landroid/support/v4/view/PagerAdapter;
.source "PicturePreviewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/plugin/image/PicturePreviewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PreviewAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;


# direct methods
.method private constructor <init>(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)V
    .locals 0

    .line 284
    iput-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-direct {p0}, Landroid/support/v4/view/PagerAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/imkit/plugin/image/PicturePreviewActivity;Lio/rong/imkit/plugin/image/PicturePreviewActivity$1;)V
    .locals 0

    .line 284
    invoke-direct {p0, p1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;-><init>(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)V

    return-void
.end method


# virtual methods
.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 353
    check-cast p3, Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 288
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-static {v0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->access$200(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 7

    .line 298
    new-instance v0, Lio/rong/photoview/PhotoView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lio/rong/photoview/PhotoView;-><init>(Landroid/content/Context;)V

    .line 299
    new-instance v1, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter$1;

    invoke-direct {v1, p0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter$1;-><init>(Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;)V

    invoke-virtual {v0, v1}, Lio/rong/photoview/PhotoView;->setOnViewTapListener(Lio/rong/photoview/PhotoViewAttacher$OnViewTapListener;)V

    const/4 v1, -0x1

    .line 330
    invoke-virtual {p1, v0, v1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    .line 331
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->access$200(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    iget-object v2, p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->uri:Ljava/lang/String;

    .line 332
    invoke-static {}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->getInstance()Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    move-result-object p1

    invoke-virtual {p1, v2}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->removePathFromShowlist(Ljava/lang/String;)V

    .line 333
    invoke-static {}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->getInstance()Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    move-result-object p1

    invoke-virtual {p1, v2}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->addPathToShowlist(Ljava/lang/String;)V

    .line 334
    invoke-static {}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->getInstance()Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;

    move-result-object v1

    new-instance v5, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter$2;

    invoke-direct {v5, p0, v0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter$2;-><init>(Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;Lio/rong/photoview/PhotoView;)V

    const/4 p1, 0x1

    new-array v6, p1, [Ljava/lang/Object;

    .line 342
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v6, p2

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 334
    invoke-virtual/range {v1 .. v6}, Lio/rong/imkit/plugin/image/AlbumBitmapCacheHelper;->getBitmap(Ljava/lang/String;IILio/rong/imkit/plugin/image/AlbumBitmapCacheHelper$ILoadImageCallback;[Ljava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 344
    invoke-virtual {v0, p1}, Lio/rong/photoview/PhotoView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 346
    :cond_0
    sget p1, Lio/rong/imkit/R$drawable;->rc_grid_image_default:I

    invoke-virtual {v0, p1}, Lio/rong/photoview/PhotoView;->setImageResource(I)V

    :goto_0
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
