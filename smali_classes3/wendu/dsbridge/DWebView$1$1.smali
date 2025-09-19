.class Lwendu/dsbridge/DWebView$1$1;
.super Ljava/lang/Object;
.source "DWebView.java"

# interfaces
.implements Lwendu/dsbridge/CompletionHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lwendu/dsbridge/DWebView$1;->call(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lwendu/dsbridge/DWebView$1;

.field final synthetic val$cb:Ljava/lang/String;


# direct methods
.method constructor <init>(Lwendu/dsbridge/DWebView$1;Ljava/lang/String;)V
    .locals 0

    .line 264
    iput-object p1, p0, Lwendu/dsbridge/DWebView$1$1;->this$1:Lwendu/dsbridge/DWebView$1;

    iput-object p2, p0, Lwendu/dsbridge/DWebView$1$1;->val$cb:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private complete(Ljava/lang/Object;Z)V
    .locals 4

    .line 283
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "code"

    const/4 v2, 0x0

    .line 284
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "data"

    .line 285
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 287
    iget-object p1, p0, Lwendu/dsbridge/DWebView$1$1;->val$cb:Ljava/lang/String;

    if-eqz p1, :cond_1

    const-string p1, "%s(%s.data);"

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    .line 289
    iget-object v3, p0, Lwendu/dsbridge/DWebView$1$1;->val$cb:Ljava/lang/String;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v2

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    if-eqz p2, :cond_0

    .line 291
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "delete window."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lwendu/dsbridge/DWebView$1$1;->val$cb:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 293
    :cond_0
    iget-object p2, p0, Lwendu/dsbridge/DWebView$1$1;->this$1:Lwendu/dsbridge/DWebView$1;

    iget-object p2, p2, Lwendu/dsbridge/DWebView$1;->this$0:Lwendu/dsbridge/DWebView;

    invoke-virtual {p2, p1}, Lwendu/dsbridge/DWebView;->evaluateJavascript(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 296
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public complete()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 273
    invoke-direct {p0, v0, v1}, Lwendu/dsbridge/DWebView$1$1;->complete(Ljava/lang/Object;Z)V

    return-void
.end method

.method public complete(Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x1

    .line 268
    invoke-direct {p0, p1, v0}, Lwendu/dsbridge/DWebView$1$1;->complete(Ljava/lang/Object;Z)V

    return-void
.end method

.method public setProgressData(Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    .line 278
    invoke-direct {p0, p1, v0}, Lwendu/dsbridge/DWebView$1$1;->complete(Ljava/lang/Object;Z)V

    return-void
.end method
