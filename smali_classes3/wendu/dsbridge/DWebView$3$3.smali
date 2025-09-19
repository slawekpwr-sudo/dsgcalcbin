.class Lwendu/dsbridge/DWebView$3$3;
.super Ljava/lang/Object;
.source "DWebView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lwendu/dsbridge/DWebView$3;->onJsPrompt(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/tencent/smtt/export/external/interfaces/JsPromptResult;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lwendu/dsbridge/DWebView$3;

.field final synthetic val$editText:Landroid/widget/EditText;

.field final synthetic val$result:Lcom/tencent/smtt/export/external/interfaces/JsPromptResult;


# direct methods
.method constructor <init>(Lwendu/dsbridge/DWebView$3;Lcom/tencent/smtt/export/external/interfaces/JsPromptResult;Landroid/widget/EditText;)V
    .locals 0

    .line 747
    iput-object p1, p0, Lwendu/dsbridge/DWebView$3$3;->this$1:Lwendu/dsbridge/DWebView$3;

    iput-object p2, p0, Lwendu/dsbridge/DWebView$3$3;->val$result:Lcom/tencent/smtt/export/external/interfaces/JsPromptResult;

    iput-object p3, p0, Lwendu/dsbridge/DWebView$3$3;->val$editText:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 750
    iget-object p1, p0, Lwendu/dsbridge/DWebView$3$3;->this$1:Lwendu/dsbridge/DWebView$3;

    iget-object p1, p1, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    invoke-static {p1}, Lwendu/dsbridge/DWebView;->access$700(Lwendu/dsbridge/DWebView;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 752
    iget-object p1, p0, Lwendu/dsbridge/DWebView$3$3;->val$result:Lcom/tencent/smtt/export/external/interfaces/JsPromptResult;

    iget-object p2, p0, Lwendu/dsbridge/DWebView$3$3;->val$editText:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/tencent/smtt/export/external/interfaces/JsPromptResult;->confirm(Ljava/lang/String;)V

    goto :goto_0

    .line 754
    :cond_0
    iget-object p1, p0, Lwendu/dsbridge/DWebView$3$3;->val$result:Lcom/tencent/smtt/export/external/interfaces/JsPromptResult;

    invoke-interface {p1}, Lcom/tencent/smtt/export/external/interfaces/JsPromptResult;->cancel()V

    :cond_1
    :goto_0
    return-void
.end method
