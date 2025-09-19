.class Lio/rong/imkit/widget/AsyncImageView$2;
.super Ljava/lang/Object;
.source "AsyncImageView.java"

# interfaces
.implements Lio/rong/imageloader/core/listener/ImageLoadingListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/widget/AsyncImageView;->setLocationResource(Landroid/net/Uri;IIILio/rong/imkit/widget/IImageLoadingListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/widget/AsyncImageView;

.field final synthetic val$loadingListener:Lio/rong/imkit/widget/IImageLoadingListener;


# direct methods
.method constructor <init>(Lio/rong/imkit/widget/AsyncImageView;Lio/rong/imkit/widget/IImageLoadingListener;)V
    .locals 0

    .line 288
    iput-object p1, p0, Lio/rong/imkit/widget/AsyncImageView$2;->this$0:Lio/rong/imkit/widget/AsyncImageView;

    iput-object p2, p0, Lio/rong/imkit/widget/AsyncImageView$2;->val$loadingListener:Lio/rong/imkit/widget/IImageLoadingListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadingCancelled(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 310
    iget-object p1, p0, Lio/rong/imkit/widget/AsyncImageView$2;->val$loadingListener:Lio/rong/imkit/widget/IImageLoadingListener;

    invoke-interface {p1}, Lio/rong/imkit/widget/IImageLoadingListener;->onLoadingFail()V

    return-void
.end method

.method public onLoadingComplete(Ljava/lang/String;Landroid/view/View;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 301
    invoke-static {}, Lio/rong/imageloader/core/ImageLoader;->getInstance()Lio/rong/imageloader/core/ImageLoader;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/imageloader/core/ImageLoader;->getDiskCache()Lio/rong/imageloader/cache/disc/DiskCache;

    move-result-object p2

    invoke-interface {p2, p1}, Lio/rong/imageloader/cache/disc/DiskCache;->get(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 302
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 303
    iget-object p2, p0, Lio/rong/imkit/widget/AsyncImageView$2;->val$loadingListener:Lio/rong/imkit/widget/IImageLoadingListener;

    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    invoke-interface {p2, p1}, Lio/rong/imkit/widget/IImageLoadingListener;->onLoadingComplete(Landroid/net/Uri;)V

    goto :goto_0

    .line 305
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/widget/AsyncImageView$2;->val$loadingListener:Lio/rong/imkit/widget/IImageLoadingListener;

    invoke-interface {p1}, Lio/rong/imkit/widget/IImageLoadingListener;->onLoadingFail()V

    :goto_0
    return-void
.end method

.method public onLoadingFailed(Ljava/lang/String;Landroid/view/View;Lio/rong/imageloader/core/assist/FailReason;)V
    .locals 0

    .line 296
    iget-object p1, p0, Lio/rong/imkit/widget/AsyncImageView$2;->val$loadingListener:Lio/rong/imkit/widget/IImageLoadingListener;

    invoke-interface {p1}, Lio/rong/imkit/widget/IImageLoadingListener;->onLoadingFail()V

    return-void
.end method

.method public onLoadingStarted(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    return-void
.end method
