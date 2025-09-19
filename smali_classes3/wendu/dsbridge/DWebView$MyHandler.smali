.class Lwendu/dsbridge/DWebView$MyHandler;
.super Landroid/os/Handler;
.source "DWebView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lwendu/dsbridge/DWebView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MyHandler"
.end annotation


# instance fields
.field mActivityReference:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lwendu/dsbridge/DWebView;


# direct methods
.method constructor <init>(Lwendu/dsbridge/DWebView;Landroid/app/Activity;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lwendu/dsbridge/DWebView$MyHandler;->this$0:Lwendu/dsbridge/DWebView;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 79
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lwendu/dsbridge/DWebView$MyHandler;->mActivityReference:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4

    .line 84
    iget-object v0, p0, Lwendu/dsbridge/DWebView$MyHandler;->mActivityReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_7

    .line 86
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_6

    const/4 v2, 0x2

    if-eq v0, v2, :cond_5

    const/4 v2, 0x3

    if-eq v0, v2, :cond_4

    const/4 v2, 0x4

    if-eq v0, v2, :cond_2

    const/4 v2, 0x5

    if-eq v0, v2, :cond_0

    goto/16 :goto_1

    .line 106
    :cond_0
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 107
    iget-object v2, p0, Lwendu/dsbridge/DWebView$MyHandler;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v2, v2, Lwendu/dsbridge/DWebView;->handlerMap:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lwendu/dsbridge/OnReturnValue;

    if-eqz v2, :cond_7

    .line 109
    invoke-static {}, Lwendu/dsbridge/DWebView;->access$400()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 110
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-interface {v2, v3}, Lwendu/dsbridge/OnReturnValue;->onValue(Ljava/lang/Object;)V

    goto :goto_0

    .line 113
    :cond_1
    :try_start_0
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-interface {v2, v3}, Lwendu/dsbridge/OnReturnValue;->onValue(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 115
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 118
    :goto_0
    iget p1, p1, Landroid/os/Message;->arg2:I

    if-ne p1, v1, :cond_7

    .line 119
    iget-object p1, p0, Lwendu/dsbridge/DWebView$MyHandler;->this$0:Lwendu/dsbridge/DWebView;

    iget-object p1, p1, Lwendu/dsbridge/DWebView;->handlerMap:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 99
    :cond_2
    iget-object p1, p0, Lwendu/dsbridge/DWebView$MyHandler;->this$0:Lwendu/dsbridge/DWebView;

    invoke-static {p1}, Lwendu/dsbridge/DWebView;->access$300(Lwendu/dsbridge/DWebView;)Lwendu/dsbridge/DWebView$JavascriptCloseWindowListener;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lwendu/dsbridge/DWebView$MyHandler;->this$0:Lwendu/dsbridge/DWebView;

    .line 100
    invoke-static {p1}, Lwendu/dsbridge/DWebView;->access$300(Lwendu/dsbridge/DWebView;)Lwendu/dsbridge/DWebView$JavascriptCloseWindowListener;

    move-result-object p1

    invoke-interface {p1}, Lwendu/dsbridge/DWebView$JavascriptCloseWindowListener;->onClose()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 101
    :cond_3
    iget-object p1, p0, Lwendu/dsbridge/DWebView$MyHandler;->this$0:Lwendu/dsbridge/DWebView;

    invoke-virtual {p1}, Lwendu/dsbridge/DWebView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->onBackPressed()V

    goto :goto_1

    .line 94
    :cond_4
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lwendu/dsbridge/DWebView$RequestInfo;

    .line 95
    iget-object v0, p0, Lwendu/dsbridge/DWebView$MyHandler;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v1, p1, Lwendu/dsbridge/DWebView$RequestInfo;->url:Ljava/lang/String;

    iget-object p1, p1, Lwendu/dsbridge/DWebView$RequestInfo;->headers:Ljava/util/Map;

    invoke-static {v0, v1, p1}, Lwendu/dsbridge/DWebView;->access$201(Lwendu/dsbridge/DWebView;Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_1

    .line 91
    :cond_5
    iget-object v0, p0, Lwendu/dsbridge/DWebView$MyHandler;->this$0:Lwendu/dsbridge/DWebView;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lwendu/dsbridge/DWebView;->access$101(Lwendu/dsbridge/DWebView;Ljava/lang/String;)V

    goto :goto_1

    .line 88
    :cond_6
    iget-object v0, p0, Lwendu/dsbridge/DWebView$MyHandler;->this$0:Lwendu/dsbridge/DWebView;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lwendu/dsbridge/DWebView;->access$000(Lwendu/dsbridge/DWebView;Ljava/lang/String;)V

    :cond_7
    :goto_1
    return-void
.end method
