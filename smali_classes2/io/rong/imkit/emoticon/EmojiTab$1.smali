.class Lio/rong/imkit/emoticon/EmojiTab$1;
.super Ljava/lang/Object;
.source "EmojiTab.java"

# interfaces
.implements Landroid/support/v4/view/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/emoticon/EmojiTab;->initView(Landroid/content/Context;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/emoticon/EmojiTab;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lio/rong/imkit/emoticon/EmojiTab;Landroid/content/Context;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lio/rong/imkit/emoticon/EmojiTab$1;->this$0:Lio/rong/imkit/emoticon/EmojiTab;

    iput-object p2, p0, Lio/rong/imkit/emoticon/EmojiTab$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 0

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 0

    return-void
.end method

.method public onPageSelected(I)V
    .locals 2

    .line 77
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmojiTab$1;->val$context:Landroid/content/Context;

    iget-object v1, p0, Lio/rong/imkit/emoticon/EmojiTab$1;->this$0:Lio/rong/imkit/emoticon/EmojiTab;

    invoke-static {v1}, Lio/rong/imkit/emoticon/EmojiTab;->access$000(Lio/rong/imkit/emoticon/EmojiTab;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lio/rong/imkit/utilities/ExtensionHistoryUtil;->setEmojiPosition(Landroid/content/Context;Ljava/lang/String;I)V

    .line 78
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmojiTab$1;->this$0:Lio/rong/imkit/emoticon/EmojiTab;

    invoke-static {v0}, Lio/rong/imkit/emoticon/EmojiTab;->access$100(Lio/rong/imkit/emoticon/EmojiTab;)I

    move-result v1

    invoke-static {v0, v1, p1}, Lio/rong/imkit/emoticon/EmojiTab;->access$200(Lio/rong/imkit/emoticon/EmojiTab;II)V

    .line 79
    iget-object v0, p0, Lio/rong/imkit/emoticon/EmojiTab$1;->this$0:Lio/rong/imkit/emoticon/EmojiTab;

    invoke-static {v0, p1}, Lio/rong/imkit/emoticon/EmojiTab;->access$102(Lio/rong/imkit/emoticon/EmojiTab;I)I

    return-void
.end method
