.class Lcom/yanhua/femv2/activity/MainActivity$14;
.super Lcom/loopj/android/http/FileAsyncHttpResponseHandler;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/MainActivity;->downloadadimgfiles(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/MainActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/MainActivity;Ljava/io/File;)V
    .locals 0

    .line 1797
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$14;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-direct {p0, p2}, Lcom/loopj/android/http/FileAsyncHttpResponseHandler;-><init>(Ljava/io/File;)V

    return-void
.end method


# virtual methods
.method public onFailure(I[Lcz/msebera/android/httpclient/Header;Ljava/lang/Throwable;Ljava/io/File;)V
    .locals 0

    return-void
.end method

.method public onSuccess(I[Lcz/msebera/android/httpclient/Header;Ljava/io/File;)V
    .locals 0

    return-void
.end method
