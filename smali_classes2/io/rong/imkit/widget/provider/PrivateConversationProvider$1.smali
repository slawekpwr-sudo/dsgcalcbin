.class Lio/rong/imkit/widget/provider/PrivateConversationProvider$1;
.super Ljava/lang/Object;
.source "PrivateConversationProvider.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/widget/provider/PrivateConversationProvider;->handleMentionedContent(Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;Landroid/view/View;Lio/rong/imkit/model/UIConversation;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/widget/provider/PrivateConversationProvider;

.field final synthetic val$builder:Landroid/text/SpannableStringBuilder;

.field final synthetic val$data:Lio/rong/imkit/model/UIConversation;

.field final synthetic val$holder:Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;

.field final synthetic val$preStr:Ljava/lang/String;

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lio/rong/imkit/widget/provider/PrivateConversationProvider;Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;Ljava/lang/String;Lio/rong/imkit/model/UIConversation;Landroid/view/View;Landroid/text/SpannableStringBuilder;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$1;->this$0:Lio/rong/imkit/widget/provider/PrivateConversationProvider;

    iput-object p2, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$1;->val$holder:Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;

    iput-object p3, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$1;->val$preStr:Ljava/lang/String;

    iput-object p4, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$1;->val$data:Lio/rong/imkit/model/UIConversation;

    iput-object p5, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$1;->val$view:Landroid/view/View;

    iput-object p6, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$1;->val$builder:Landroid/text/SpannableStringBuilder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 78
    iget-object v0, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$1;->val$holder:Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;

    iget-object v0, v0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;->content:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getWidth()I

    move-result v0

    const/16 v1, 0x21

    const/4 v2, 0x0

    const-string v3, " "

    const/16 v4, 0x3c

    if-le v0, v4, :cond_0

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$1;->val$preStr:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$1;->val$data:Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v3}, Lio/rong/imkit/model/UIConversation;->getConversationContent()Landroid/text/Spannable;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$1;->val$holder:Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;

    iget-object v3, v3, Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;->content:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v3

    iget-object v4, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$1;->val$holder:Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;

    iget-object v4, v4, Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;->content:Landroid/widget/TextView;

    invoke-virtual {v4}, Landroid/widget/TextView;->getWidth()I

    move-result v4

    add-int/lit8 v4, v4, -0x28

    int-to-float v4, v4

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v0, v3, v4, v5}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 80
    new-instance v3, Landroid/text/SpannableString;

    invoke-direct {v3, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 81
    new-instance v0, Landroid/text/style/ForegroundColorSpan;

    iget-object v4, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$1;->val$view:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lio/rong/imkit/R$color;->rc_mentioned_color:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-direct {v0, v4}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    iget-object v4, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$1;->val$preStr:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v3, v0, v2, v4, v1}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 82
    iget-object v0, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$1;->val$builder:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    goto :goto_0

    .line 84
    :cond_0
    new-instance v0, Landroid/text/SpannableString;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$1;->val$preStr:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$1;->val$data:Lio/rong/imkit/model/UIConversation;

    invoke-virtual {v3}, Lio/rong/imkit/model/UIConversation;->getConversationContent()Landroid/text/Spannable;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 85
    new-instance v3, Landroid/text/style/ForegroundColorSpan;

    iget-object v4, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$1;->val$view:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lio/rong/imkit/R$color;->rc_mentioned_color:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-direct {v3, v4}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    iget-object v4, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$1;->val$preStr:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v0, v3, v2, v4, v1}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 86
    iget-object v1, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$1;->val$builder:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v1, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 88
    :goto_0
    iget-object v0, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$1;->val$builder:Landroid/text/SpannableStringBuilder;

    invoke-static {v0}, Lio/rong/imkit/emoticon/AndroidEmoji;->ensure(Landroid/text/Spannable;)V

    .line 89
    iget-object v0, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$1;->val$holder:Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;

    iget-object v0, v0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$ViewHolder;->content:Landroid/widget/TextView;

    iget-object v1, p0, Lio/rong/imkit/widget/provider/PrivateConversationProvider$1;->val$builder:Landroid/text/SpannableStringBuilder;

    sget-object v2, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    return-void
.end method
