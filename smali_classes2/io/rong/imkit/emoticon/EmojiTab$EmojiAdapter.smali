.class Lio/rong/imkit/emoticon/EmojiTab$EmojiAdapter;
.super Landroid/widget/BaseAdapter;
.source "EmojiTab.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/emoticon/EmojiTab;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EmojiAdapter"
.end annotation


# instance fields
.field count:I

.field index:I

.field final synthetic this$0:Lio/rong/imkit/emoticon/EmojiTab;


# direct methods
.method public constructor <init>(Lio/rong/imkit/emoticon/EmojiTab;II)V
    .locals 0

    .line 162
    iput-object p1, p0, Lio/rong/imkit/emoticon/EmojiTab$EmojiAdapter;->this$0:Lio/rong/imkit/emoticon/EmojiTab;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 163
    invoke-static {p1}, Lio/rong/imkit/emoticon/EmojiTab;->access$400(Lio/rong/imkit/emoticon/EmojiTab;)I

    move-result p1

    sub-int/2addr p3, p2

    invoke-static {p1, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lio/rong/imkit/emoticon/EmojiTab$EmojiAdapter;->count:I

    .line 164
    iput p2, p0, Lio/rong/imkit/emoticon/EmojiTab$EmojiAdapter;->index:I

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 169
    iget v0, p0, Lio/rong/imkit/emoticon/EmojiTab$EmojiAdapter;->count:I

    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    if-nez p2, :cond_0

    .line 186
    new-instance p2, Lio/rong/imkit/emoticon/EmojiTab$ViewHolder;

    iget-object v0, p0, Lio/rong/imkit/emoticon/EmojiTab$EmojiAdapter;->this$0:Lio/rong/imkit/emoticon/EmojiTab;

    const/4 v1, 0x0

    invoke-direct {p2, v0, v1}, Lio/rong/imkit/emoticon/EmojiTab$ViewHolder;-><init>(Lio/rong/imkit/emoticon/EmojiTab;Lio/rong/imkit/emoticon/EmojiTab$1;)V

    .line 187
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmojiTab$EmojiAdapter;->this$0:Lio/rong/imkit/emoticon/EmojiTab;

    invoke-static {v0}, Lio/rong/imkit/emoticon/EmojiTab;->access$300(Lio/rong/imkit/emoticon/EmojiTab;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v2, Lio/rong/imkit/R$layout;->rc_ext_emoji_item:I

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 188
    sget v1, Lio/rong/imkit/R$id;->rc_ext_emoji_item:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p2, Lio/rong/imkit/emoticon/EmojiTab$ViewHolder;->emojiIV:Landroid/widget/ImageView;

    .line 189
    invoke-virtual {v0, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    move-object p2, v0

    .line 191
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/emoticon/EmojiTab$ViewHolder;

    .line 192
    iget-object v1, p0, Lio/rong/imkit/emoticon/EmojiTab$EmojiAdapter;->this$0:Lio/rong/imkit/emoticon/EmojiTab;

    invoke-static {v1}, Lio/rong/imkit/emoticon/EmojiTab;->access$400(Lio/rong/imkit/emoticon/EmojiTab;)I

    move-result v1

    if-eq p1, v1, :cond_2

    iget v1, p0, Lio/rong/imkit/emoticon/EmojiTab$EmojiAdapter;->index:I

    add-int/2addr v1, p1

    invoke-static {}, Lio/rong/imkit/emoticon/AndroidEmoji;->getEmojiSize()I

    move-result v2

    if-ne v1, v2, :cond_1

    goto :goto_0

    .line 195
    :cond_1
    iget-object v0, v0, Lio/rong/imkit/emoticon/EmojiTab$ViewHolder;->emojiIV:Landroid/widget/ImageView;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p3

    iget v1, p0, Lio/rong/imkit/emoticon/EmojiTab$EmojiAdapter;->index:I

    add-int/2addr v1, p1

    invoke-static {p3, v1}, Lio/rong/imkit/emoticon/AndroidEmoji;->getEmojiDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 193
    :cond_2
    :goto_0
    iget-object p1, v0, Lio/rong/imkit/emoticon/EmojiTab$ViewHolder;->emojiIV:Landroid/widget/ImageView;

    sget p3, Lio/rong/imkit/R$drawable;->rc_icon_emoji_delete:I

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    :goto_1
    return-object p2
.end method
