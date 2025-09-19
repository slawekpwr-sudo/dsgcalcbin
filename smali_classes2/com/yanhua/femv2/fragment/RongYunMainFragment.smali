.class public Lcom/yanhua/femv2/fragment/RongYunMainFragment;
.super Landroid/support/v4/app/Fragment;
.source "RongYunMainFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/fragment/RongYunMainFragment$MyViewPagerAdapter;
    }
.end annotation


# static fields
.field private static final CURR_INDEX:Ljava/lang/String; = "currIndex"

.field private static currIndex:I


# instance fields
.field private fragmentManager:Landroid/support/v4/app/FragmentManager;

.field private fragmentTags:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private jishiquan:Landroid/widget/TextView;

.field private mContext:Landroid/content/Context;

.field mConversationListDynamicFragment:Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;

.field private mFragment:Landroid/support/v4/app/Fragment;

.field private mFragmentArrays:[Landroid/support/v4/app/Fragment;

.field private mTabTitles:[Ljava/lang/String;

.field mTechCircleFragment:Lcom/yanhua/femv2/fragment/TechCircleFragment;

.field private viewPager:Landroid/support/v4/view/ViewPager;

.field private xiaoxi:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 35
    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    const/4 v0, 0x5

    new-array v1, v0, [Landroid/support/v4/app/Fragment;

    .line 41
    iput-object v1, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->mFragmentArrays:[Landroid/support/v4/app/Fragment;

    const/4 v1, 0x0

    .line 43
    iput-object v1, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->mFragment:Landroid/support/v4/app/Fragment;

    new-array v0, v0, [Ljava/lang/String;

    .line 44
    iput-object v0, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->mTabTitles:[Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/fragment/RongYunMainFragment;I)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->setTabSelection(I)V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/fragment/RongYunMainFragment;)[Landroid/support/v4/app/Fragment;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->mFragmentArrays:[Landroid/support/v4/app/Fragment;

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/fragment/RongYunMainFragment;)[Ljava/lang/String;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->mTabTitles:[Ljava/lang/String;

    return-object p0
.end method

.method private hideFragments(Landroid/support/v4/app/FragmentTransaction;)V
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->mConversationListDynamicFragment:Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;

    if-eqz v0, :cond_0

    .line 139
    invoke-virtual {p1, v0}, Landroid/support/v4/app/FragmentTransaction;->hide(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    .line 141
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->mTechCircleFragment:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    if-eqz v0, :cond_1

    .line 142
    invoke-virtual {p1, v0}, Landroid/support/v4/app/FragmentTransaction;->hide(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    :cond_1
    return-void
.end method

.method private setTabSelection(I)V
    .locals 7

    .line 106
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->fragmentManager:Landroid/support/v4/app/FragmentManager;

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    .line 107
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->hideFragments(Landroid/support/v4/app/FragmentTransaction;)V

    const v1, 0x7f090456

    const v2, 0x7f080278

    const v3, 0x7f060119

    const v4, 0x7f060023

    const/high16 v5, -0x1000000

    if-eqz p1, :cond_2

    const/4 v6, 0x1

    if-eq p1, v6, :cond_0

    goto/16 :goto_0

    .line 122
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->xiaoxi:Landroid/widget/TextView;

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 123
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->xiaoxi:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v5

    invoke-virtual {v5}, Landroid/support/v4/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 124
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->jishiquan:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v4

    invoke-virtual {v4}, Landroid/support/v4/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 125
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->jishiquan:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    invoke-virtual {v3}, Landroid/support/v4/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 126
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->mConversationListDynamicFragment:Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;

    if-nez p1, :cond_1

    .line 127
    new-instance p1, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;

    invoke-direct {p1}, Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->mConversationListDynamicFragment:Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;

    .line 128
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->mConversationListDynamicFragment:Lcom/yanhua/femv2/fragment/ConversationListDynamicFragment;

    invoke-virtual {v0, v1, p1}, Landroid/support/v4/app/FragmentTransaction;->add(ILandroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    goto :goto_0

    .line 130
    :cond_1
    invoke-virtual {v0, p1}, Landroid/support/v4/app/FragmentTransaction;->show(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    goto :goto_0

    .line 110
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->jishiquan:Landroid/widget/TextView;

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 111
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->jishiquan:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v5

    invoke-virtual {v5}, Landroid/support/v4/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 112
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->xiaoxi:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v4

    invoke-virtual {v4}, Landroid/support/v4/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 113
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->xiaoxi:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    invoke-virtual {v3}, Landroid/support/v4/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 114
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->mTechCircleFragment:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    if-nez p1, :cond_3

    .line 115
    new-instance p1, Lcom/yanhua/femv2/fragment/TechCircleFragment;

    invoke-direct {p1}, Lcom/yanhua/femv2/fragment/TechCircleFragment;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->mTechCircleFragment:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    .line 116
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->mTechCircleFragment:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    invoke-virtual {v0, v1, p1}, Landroid/support/v4/app/FragmentTransaction;->add(ILandroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    goto :goto_0

    .line 118
    :cond_3
    invoke-virtual {v0, p1}, Landroid/support/v4/app/FragmentTransaction;->show(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    .line 134
    :goto_0
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentTransaction;->commitAllowingStateLoss()I

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 54
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const/4 p3, 0x0

    const v0, 0x7f0c0177

    .line 59
    invoke-virtual {p1, v0, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    const p2, 0x7f09020e

    .line 60
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->jishiquan:Landroid/widget/TextView;

    const p2, 0x7f090520

    .line 61
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->xiaoxi:Landroid/widget/TextView;

    .line 62
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->xiaoxi:Landroid/widget/TextView;

    new-instance v0, Lcom/yanhua/femv2/fragment/RongYunMainFragment$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/fragment/RongYunMainFragment$1;-><init>(Lcom/yanhua/femv2/fragment/RongYunMainFragment;)V

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 68
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->jishiquan:Landroid/widget/TextView;

    new-instance v0, Lcom/yanhua/femv2/fragment/RongYunMainFragment$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/fragment/RongYunMainFragment$2;-><init>(Lcom/yanhua/femv2/fragment/RongYunMainFragment;)V

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 74
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroid/support/v4/app/FragmentActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p2

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->fragmentManager:Landroid/support/v4/app/FragmentManager;

    .line 75
    invoke-direct {p0, p3}, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->setTabSelection(I)V

    return-object p1
.end method

.method public onResume()V
    .locals 0

    .line 81
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onResume()V

    return-void
.end method
