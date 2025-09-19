.class Lcom/yanhua/femv2/activity/MainActivity$11$1;
.super Lcom/loopj/android/http/AsyncHttpResponseHandler;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/MainActivity$11;->onResult(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/MainActivity$11;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/MainActivity$11;)V
    .locals 0

    .line 1607
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$11$1;->this$1:Lcom/yanhua/femv2/activity/MainActivity$11;

    invoke-direct {p0}, Lcom/loopj/android/http/AsyncHttpResponseHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I[Lcz/msebera/android/httpclient/Header;[BLjava/lang/Throwable;)V
    .locals 0

    return-void
.end method

.method public onSuccess(I[Lcz/msebera/android/httpclient/Header;[B)V
    .locals 0

    return-void
.end method
