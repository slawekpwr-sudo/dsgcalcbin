.class Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter$1;
.super Ljava/lang/Object;
.source "PicturePreviewActivity.java"

# interfaces
.implements Lio/rong/photoview/PhotoViewAttacher$OnViewTapListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;->instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;


# direct methods
.method constructor <init>(Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;)V
    .locals 0

    .line 299
    iput-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter$1;->this$1:Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewTap(Landroid/view/View;FF)V
    .locals 1

    .line 302
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter$1;->this$1:Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;

    iget-object p1, p1, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    iget-object p2, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter$1;->this$1:Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;

    iget-object p2, p2, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-static {p2}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->access$900(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Z

    move-result p2

    xor-int/lit8 p2, p2, 0x1

    invoke-static {p1, p2}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->access$902(Lio/rong/imkit/plugin/image/PicturePreviewActivity;Z)Z

    .line 304
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter$1;->this$1:Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;

    iget-object p1, p1, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->access$900(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Z

    move-result p1

    const/16 p2, 0x10

    const/16 p3, 0x400

    if-eqz p1, :cond_1

    .line 305
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v0, 0x4

    if-ge p1, p2, :cond_0

    .line 306
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter$1;->this$1:Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;

    iget-object p1, p1, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-virtual {p1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, p3, p3}, Landroid/view/Window;->setFlags(II)V

    goto :goto_0

    .line 309
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter$1;->this$1:Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;

    iget-object p1, p1, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-virtual {p1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    .line 311
    invoke-virtual {p1, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 313
    :goto_0
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter$1;->this$1:Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;

    iget-object p1, p1, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->access$1000(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 314
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter$1;->this$1:Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;

    iget-object p1, p1, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->access$1100(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    .line 316
    :cond_1
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v0, 0x0

    if-ge p1, p2, :cond_2

    .line 317
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter$1;->this$1:Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;

    iget-object p1, p1, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-virtual {p1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, p3, p3}, Landroid/view/Window;->setFlags(II)V

    goto :goto_1

    .line 320
    :cond_2
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter$1;->this$1:Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;

    iget-object p1, p1, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-virtual {p1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    .line 322
    invoke-virtual {p1, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 324
    :goto_1
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter$1;->this$1:Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;

    iget-object p1, p1, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->access$1000(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 325
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter$1;->this$1:Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;

    iget-object p1, p1, Lio/rong/imkit/plugin/image/PicturePreviewActivity$PreviewAdapter;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->access$1100(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_2
    return-void
.end method
