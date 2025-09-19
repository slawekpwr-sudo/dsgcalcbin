.class Lwendu/dsbridge/DWebView$2;
.super Ljava/lang/Object;
.source "DWebView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lwendu/dsbridge/DWebView;->addInternalJavascriptObject()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lwendu/dsbridge/DWebView;


# direct methods
.method constructor <init>(Lwendu/dsbridge/DWebView;)V
    .locals 0

    .line 331
    iput-object p1, p0, Lwendu/dsbridge/DWebView$2;->this$0:Lwendu/dsbridge/DWebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public closePage(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 372
    new-instance p1, Landroid/os/Message;

    invoke-direct {p1}, Landroid/os/Message;-><init>()V

    const/4 v0, 0x4

    .line 373
    iput v0, p1, Landroid/os/Message;->what:I

    .line 374
    iget-object v0, p0, Lwendu/dsbridge/DWebView$2;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->mainThreadHandler:Lwendu/dsbridge/DWebView$MyHandler;

    invoke-virtual {v0, p1}, Lwendu/dsbridge/DWebView$MyHandler;->sendMessage(Landroid/os/Message;)Z

    const/4 p1, 0x0

    return-object p1
.end method

.method public disableJavascriptDialogBlock(Ljava/lang/Object;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 381
    check-cast p1, Lorg/json/JSONObject;

    .line 382
    iget-object v0, p0, Lwendu/dsbridge/DWebView$2;->this$0:Lwendu/dsbridge/DWebView;

    const-string v1, "disable"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-static {v0, p1}, Lwendu/dsbridge/DWebView;->access$702(Lwendu/dsbridge/DWebView;Z)Z

    return-void
.end method

.method public dsinit(Ljava/lang/Object;)V
    .locals 0
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 388
    iget-object p1, p0, Lwendu/dsbridge/DWebView$2;->this$0:Lwendu/dsbridge/DWebView;

    invoke-static {p1}, Lwendu/dsbridge/DWebView;->access$800(Lwendu/dsbridge/DWebView;)V

    return-void
.end method

.method public hasNativeMethod(Ljava/lang/Object;)Z
    .locals 8
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 337
    check-cast p1, Lorg/json/JSONObject;

    const-string v0, "name"

    .line 338
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "type"

    .line 339
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 340
    iget-object v1, p0, Lwendu/dsbridge/DWebView$2;->this$0:Lwendu/dsbridge/DWebView;

    invoke-static {v1, v0}, Lwendu/dsbridge/DWebView;->access$500(Lwendu/dsbridge/DWebView;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 341
    iget-object v1, p0, Lwendu/dsbridge/DWebView$2;->this$0:Lwendu/dsbridge/DWebView;

    invoke-static {v1}, Lwendu/dsbridge/DWebView;->access$600(Lwendu/dsbridge/DWebView;)Ljava/util/Map;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v3, v0, v2

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 343
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x1

    .line 347
    :try_start_0
    aget-object v5, v0, v4

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Class;

    const-class v7, Ljava/lang/Object;

    aput-object v7, v6, v2

    const-class v7, Lwendu/dsbridge/CompletionHandler;

    aput-object v7, v6, v4

    invoke-virtual {v1, v5, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    goto :goto_0

    .line 352
    :catch_0
    :try_start_1
    aget-object v0, v0, v4

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Ljava/lang/Object;

    aput-object v6, v5, v2

    invoke-virtual {v1, v0, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v3, :cond_2

    .line 358
    const-class v1, Landroid/webkit/JavascriptInterface;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v1

    check-cast v1, Landroid/webkit/JavascriptInterface;

    if-eqz v1, :cond_2

    const-string v1, "all"

    .line 360
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    if-eqz v0, :cond_0

    const-string v1, "asyn"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    if-nez v0, :cond_2

    const-string v0, "syn"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    return v4

    :cond_2
    return v2
.end method

.method public returnValue(Ljava/lang/Object;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 394
    check-cast p1, Lorg/json/JSONObject;

    .line 395
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    const/4 v1, 0x5

    .line 396
    iput v1, v0, Landroid/os/Message;->what:I

    const-string v1, "id"

    .line 397
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Landroid/os/Message;->arg1:I

    const-string v1, "complete"

    .line 398
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput v1, v0, Landroid/os/Message;->arg2:I

    const-string v1, "data"

    .line 399
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 400
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 402
    :cond_0
    iget-object p1, p0, Lwendu/dsbridge/DWebView$2;->this$0:Lwendu/dsbridge/DWebView;

    iget-object p1, p1, Lwendu/dsbridge/DWebView;->mainThreadHandler:Lwendu/dsbridge/DWebView$MyHandler;

    invoke-virtual {p1, v0}, Lwendu/dsbridge/DWebView$MyHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
