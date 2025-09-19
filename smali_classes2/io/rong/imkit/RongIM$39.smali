.class Lio/rong/imkit/RongIM$39;
.super Ljava/lang/Object;
.source "RongIM.java"

# interfaces
.implements Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/RongIM;->downloadMedia(Ljava/lang/String;Lio/rong/imlib/RongIMClient$DownloadMediaCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/RongIM;

.field final synthetic val$callback:Lio/rong/imlib/RongIMClient$DownloadMediaCallback;


# direct methods
.method constructor <init>(Lio/rong/imkit/RongIM;Lio/rong/imlib/RongIMClient$DownloadMediaCallback;)V
    .locals 0

    .line 3444
    iput-object p1, p0, Lio/rong/imkit/RongIM$39;->this$0:Lio/rong/imkit/RongIM;

    iput-object p2, p0, Lio/rong/imkit/RongIM$39;->val$callback:Lio/rong/imlib/RongIMClient$DownloadMediaCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressUpdate(Ljava/lang/String;Landroid/view/View;II)V
    .locals 0

    .line 3447
    iget-object p1, p0, Lio/rong/imkit/RongIM$39;->val$callback:Lio/rong/imlib/RongIMClient$DownloadMediaCallback;

    if-eqz p1, :cond_0

    mul-int/lit8 p3, p3, 0x64

    .line 3448
    div-int/2addr p3, p4

    invoke-virtual {p1, p3}, Lio/rong/imlib/RongIMClient$DownloadMediaCallback;->onProgress(I)V

    :cond_0
    return-void
.end method
