.class Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager$1;
.super Ljava/lang/Object;
.source "LoopViewPager.java"

# interfaces
.implements Landroid/support/v4/view/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private mPreviousOffset:F

.field private mPreviousPosition:F

.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;)V
    .locals 0

    .line 158
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager$1;->this$0:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 p1, -0x40800000    # -1.0f

    .line 159
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager$1;->mPreviousOffset:F

    .line 160
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager$1;->mPreviousPosition:F

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 2

    .line 230
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager$1;->this$0:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->access$000(Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 231
    :goto_0
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager$1;->this$0:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->access$000(Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 232
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager$1;->this$0:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->access$000(Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    if-eqz v1, :cond_0

    .line 234
    invoke-interface {v1, p1}, Landroid/support/v4/view/ViewPager$OnPageChangeListener;->onPageScrollStateChanged(I)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 8

    .line 193
    iput p2, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager$1;->mPreviousOffset:F

    .line 195
    iget-object p3, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager$1;->this$0:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;

    invoke-static {p3}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->access$000(Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;)Ljava/util/List;

    move-result-object p3

    if-eqz p3, :cond_2

    const/4 p3, 0x0

    const/4 v0, 0x0

    .line 196
    :goto_0
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager$1;->this$0:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->access$000(Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 197
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager$1;->this$0:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->access$000(Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    if-eqz v1, :cond_1

    float-to-double v2, p2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    const/4 v6, 0x0

    cmpl-double v7, v2, v4

    if-lez v7, :cond_0

    .line 210
    invoke-interface {v1, p3, v6, p3}, Landroid/support/v4/view/ViewPager$OnPageChangeListener;->onPageScrolled(IFI)V

    goto :goto_1

    .line 212
    :cond_0
    invoke-interface {v1, p1, v6, p3}, Landroid/support/v4/view/ViewPager$OnPageChangeListener;->onPageScrolled(IFI)V

    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public onPageSelected(I)V
    .locals 2

    .line 167
    iget v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager$1;->mPreviousPosition:F

    int-to-float v1, p1

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1

    .line 168
    iput v1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager$1;->mPreviousPosition:F

    .line 170
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager$1;->this$0:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->access$000(Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 171
    :goto_0
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager$1;->this$0:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->access$000(Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 172
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager$1;->this$0:Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;->access$000(Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopViewPager;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    if-eqz v1, :cond_0

    .line 174
    invoke-interface {v1, p1}, Landroid/support/v4/view/ViewPager$OnPageChangeListener;->onPageSelected(I)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
