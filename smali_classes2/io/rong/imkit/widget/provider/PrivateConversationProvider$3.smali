.class Lio/rong/imkit/widget/provider/PrivateConversationProvider$3;
.super Ljava/lang/Object;
.source "PrivateConversationProvider.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/widget/provider/PrivateConversationProvider;->handleCommonContent(Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;Lio/rong/imkit/model/UIConversation;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/widget/provider/PrivateConversationProvider;

.field final synthetic val$cutStr:Ljava/lang/CharSequence;

.field final synthetic val$data:Lio/rong/imkit/model/UIConversation;

.field final synthetic val$holder:Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;


# direct methods
.method constructor <init>(Lio/rong/imkit/widget/provider/PrivateConversationProvider;Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;Ljava/lang/CharSequence;Lio/rong/imkit/model/UIConversation;)V
    .locals 0

    .line 140
    iput-object p1, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$3;->this$0:Lio/rong/imkit/widget/provider/PrivateConversationProvider;

    iput-object p2, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$3;->val$holder:Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;

    iput-object p3, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$3;->val$cutStr:Ljava/lang/CharSequence;

    iput-object p4, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$3;->val$data:Lio/rong/imkit/model/UIConversation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 143
    iget-object v0, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$3;->val$holder:Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;

    iget-object v0, v0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;->content:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getWidth()I

    move-result v0

    const/16 v1, 0x3c

    if-le v0, v1, :cond_0

    iget-object v0, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$3;->val$cutStr:Ljava/lang/CharSequence;

    if-eqz v0, :cond_0

    .line 144
    iget-object v0, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$3;->val$data:Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v0}, Lio/rong/imkit/model/UIConversation;->getConversationContent()Landroid/text/Spannable;

    move-result-object v0

    iget-object v2, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$3;->val$holder:Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;

    iget-object v2, v2, Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;->content:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    iget-object v3, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$3;->val$holder:Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;

    iget-object v3, v3, Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;->content:Landroid/widget/TextView;

    .line 145
    invoke-virtual {v3}, Landroid/widget/TextView;->getWidth()I

    move-result v3

    sub-int/2addr v3, v1

    int-to-float v1, v3

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 144
    invoke-static {v0, v2, v1, v3}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 146
    iget-object v1, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$3;->val$holder:Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;

    iget-object v1, v1, Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;->content:Landroid/widget/TextView;

    sget-object v2, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {v1, v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    goto :goto_0

    .line 148
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$3;->val$holder:Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;

    iget-object v0, v0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;->content:Landroid/widget/TextView;

    iget-object v1, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$3;->val$cutStr:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method
