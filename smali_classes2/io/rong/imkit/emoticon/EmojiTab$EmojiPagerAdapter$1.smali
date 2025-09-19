.class Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter$1;
.super Ljava/lang/Object;
.source "EmojiTab.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter;->instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter;


# direct methods
.method constructor <init>(Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter$1;->this$1:Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 111
    iget-object p1, p0, Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter$1;->this$1:Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter;

    iget-object p1, p1, Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter;->this$0:Lio/rong/imkit/emoticon/EmojiTab;

    invoke-static {p1}, Lio/rong/imkit/emoticon/EmojiTab;->access$500(Lio/rong/imkit/emoticon/EmojiTab;)Lio/rong/imkit/emoticon/IEmojiItemClickListener;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 112
    iget-object p1, p0, Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter$1;->this$1:Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter;

    iget-object p1, p1, Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter;->this$0:Lio/rong/imkit/emoticon/EmojiTab;

    invoke-static {p1}, Lio/rong/imkit/emoticon/EmojiTab;->access$100(Lio/rong/imkit/emoticon/EmojiTab;)I

    move-result p1

    iget-object p2, p0, Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter$1;->this$1:Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter;

    iget-object p2, p2, Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter;->this$0:Lio/rong/imkit/emoticon/EmojiTab;

    invoke-static {p2}, Lio/rong/imkit/emoticon/EmojiTab;->access$400(Lio/rong/imkit/emoticon/EmojiTab;)I

    move-result p2

    mul-int p1, p1, p2

    add-int/2addr p1, p3

    .line 113
    iget-object p2, p0, Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter$1;->this$1:Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter;

    iget-object p2, p2, Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter;->this$0:Lio/rong/imkit/emoticon/EmojiTab;

    invoke-static {p2}, Lio/rong/imkit/emoticon/EmojiTab;->access$400(Lio/rong/imkit/emoticon/EmojiTab;)I

    move-result p2

    if-ne p3, p2, :cond_0

    .line 114
    iget-object p1, p0, Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter$1;->this$1:Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter;

    iget-object p1, p1, Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter;->this$0:Lio/rong/imkit/emoticon/EmojiTab;

    invoke-static {p1}, Lio/rong/imkit/emoticon/EmojiTab;->access$500(Lio/rong/imkit/emoticon/EmojiTab;)Lio/rong/imkit/emoticon/IEmojiItemClickListener;

    move-result-object p1

    invoke-interface {p1}, Lio/rong/imkit/emoticon/IEmojiItemClickListener;->onDeleteClick()V

    goto :goto_1

    .line 116
    :cond_0
    invoke-static {}, Lio/rong/imkit/emoticon/AndroidEmoji;->getEmojiSize()I

    move-result p2

    if-lt p1, p2, :cond_1

    .line 117
    iget-object p1, p0, Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter$1;->this$1:Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter;

    iget-object p1, p1, Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter;->this$0:Lio/rong/imkit/emoticon/EmojiTab;

    invoke-static {p1}, Lio/rong/imkit/emoticon/EmojiTab;->access$500(Lio/rong/imkit/emoticon/EmojiTab;)Lio/rong/imkit/emoticon/IEmojiItemClickListener;

    move-result-object p1

    invoke-interface {p1}, Lio/rong/imkit/emoticon/IEmojiItemClickListener;->onDeleteClick()V

    goto :goto_1

    .line 119
    :cond_1
    invoke-static {p1}, Lio/rong/imkit/emoticon/AndroidEmoji;->getEmojiCode(I)I

    move-result p1

    .line 120
    invoke-static {p1}, Ljava/lang/Character;->toChars(I)[C

    move-result-object p1

    const/4 p2, 0x0

    .line 121
    aget-char p2, p1, p2

    invoke-static {p2}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x1

    .line 122
    :goto_0
    array-length p4, p1

    if-ge p3, p4, :cond_2

    .line 123
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-char p2, p1, p3

    invoke-static {p2}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 125
    :cond_2
    iget-object p1, p0, Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter$1;->this$1:Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter;

    iget-object p1, p1, Lio/rong/imkit/emoticon/EmojiTab$EmojiPagerAdapter;->this$0:Lio/rong/imkit/emoticon/EmojiTab;

    invoke-static {p1}, Lio/rong/imkit/emoticon/EmojiTab;->access$500(Lio/rong/imkit/emoticon/EmojiTab;)Lio/rong/imkit/emoticon/IEmojiItemClickListener;

    move-result-object p1

    invoke-interface {p1, p2}, Lio/rong/imkit/emoticon/IEmojiItemClickListener;->onEmojiClick(Ljava/lang/String;)V

    :cond_3
    :goto_1
    return-void
.end method
