.class Lwendu/dsbridge/DWebView$3$2;
.super Ljava/lang/Object;
.source "DWebView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lwendu/dsbridge/DWebView$3;->onJsConfirm(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;Ljava/lang/String;Lcom/tencent/smtt/export/external/interfaces/JsResult;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lwendu/dsbridge/DWebView$3;

.field final synthetic val$result:Lcom/tencent/smtt/export/external/interfaces/JsResult;


# direct methods
.method constructor <init>(Lwendu/dsbridge/DWebView$3;Lcom/tencent/smtt/export/external/interfaces/JsResult;)V
    .locals 0

    .line 708
    iput-object p1, p0, Lwendu/dsbridge/DWebView$3$2;->this$1:Lwendu/dsbridge/DWebView$3;

    iput-object p2, p0, Lwendu/dsbridge/DWebView$3$2;->val$result:Lcom/tencent/smtt/export/external/interfaces/JsResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 711
    iget-object p1, p0, Lwendu/dsbridge/DWebView$3$2;->this$1:Lwendu/dsbridge/DWebView$3;

    iget-object p1, p1, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    invoke-static {p1}, Lwendu/dsbridge/DWebView;->access$700(Lwendu/dsbridge/DWebView;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 713
    iget-object p1, p0, Lwendu/dsbridge/DWebView$3$2;->val$result:Lcom/tencent/smtt/export/external/interfaces/JsResult;

    invoke-interface {p1}, Lcom/tencent/smtt/export/external/interfaces/JsResult;->confirm()V

    goto :goto_0

    .line 715
    :cond_0
    iget-object p1, p0, Lwendu/dsbridge/DWebView$3$2;->val$result:Lcom/tencent/smtt/export/external/interfaces/JsResult;

    invoke-interface {p1}, Lcom/tencent/smtt/export/external/interfaces/JsResult;->cancel()V

    :cond_1
    :goto_0
    return-void
.end method
