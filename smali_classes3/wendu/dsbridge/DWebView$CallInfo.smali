.class Lwendu/dsbridge/DWebView$CallInfo;
.super Ljava/lang/Object;
.source "DWebView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lwendu/dsbridge/DWebView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CallInfo"
.end annotation


# instance fields
.field public callbackId:I

.field public data:Ljava/lang/String;

.field public method:Ljava/lang/String;

.field final synthetic this$0:Lwendu/dsbridge/DWebView;


# direct methods
.method public constructor <init>(Lwendu/dsbridge/DWebView;Ljava/lang/String;I[Ljava/lang/Object;)V
    .locals 0

    .line 471
    iput-object p1, p0, Lwendu/dsbridge/DWebView$CallInfo;->this$0:Lwendu/dsbridge/DWebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 491
    iput-object p1, p0, Lwendu/dsbridge/DWebView$CallInfo;->data:Ljava/lang/String;

    if-nez p4, :cond_0

    const/4 p1, 0x0

    new-array p4, p1, [Ljava/lang/Object;

    .line 473
    :cond_0
    new-instance p1, Lorg/json/JSONArray;

    invoke-static {p4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p4

    invoke-direct {p1, p4}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lwendu/dsbridge/DWebView$CallInfo;->data:Ljava/lang/String;

    .line 474
    iput p3, p0, Lwendu/dsbridge/DWebView$CallInfo;->callbackId:I

    .line 475
    iput-object p2, p0, Lwendu/dsbridge/DWebView$CallInfo;->method:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    .line 480
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "method"

    .line 482
    iget-object v2, p0, Lwendu/dsbridge/DWebView$CallInfo;->method:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "callbackId"

    .line 483
    iget v2, p0, Lwendu/dsbridge/DWebView$CallInfo;->callbackId:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "data"

    .line 484
    iget-object v2, p0, Lwendu/dsbridge/DWebView$CallInfo;->data:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 486
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    .line 488
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
