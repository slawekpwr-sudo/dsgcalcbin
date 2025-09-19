.class Lcom/yanhua/femv2/activity/SplashActivity$21;
.super Lcom/loopj/android/http/FileAsyncHttpResponseHandler;
.source "SplashActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/SplashActivity;->downloadadimgfiles(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/SplashActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/SplashActivity;Ljava/io/File;)V
    .locals 0

    .line 1072
    iput-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity$21;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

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
