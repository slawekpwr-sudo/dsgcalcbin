.class public Lcom/yanhua/femv2/activity/RongContactListActivity;
.super Landroid/app/Activity;
.source "RongContactListActivity.java"


# static fields
.field public static final ACTIVITY_TYPE_CONVERSATION:I = 0x0

.field public static final ACTIVITY_TYPE_KEY:Ljava/lang/String; = "activity_type_key"

.field public static final ACTIVITY_TYPE_SELECT:I = 0x1

.field public static final CONVERSATION_TYPE_DEF:I = 0x1

.field public static final CONVERSATION_TYPE_GROUP:I = 0x0

.field public static final CONVERSATION_TYPE_USER:I = 0x1

.field private static final GROUP_SELECT_REQ_CODE:I = 0x64

.field public static final GROUP_TYPE_KEY:Ljava/lang/String; = "group_type_key"

.field public static final ORIENTATION:Ljava/lang/String; = "orientation"

.field private static final SALE_GROUP_SELECT_REQ_CODE:I = 0x65

.field public static final SELECT_CONVERSATION_TYPE_KEY:Ljava/lang/String; = "select_conversation_type_key"

.field public static final SELECT_ID_KEY:Ljava/lang/String; = "select_id_key"

.field public static final SELECT_NAME_KEY:Ljava/lang/String; = "select_name_key"

.field private static final TAG:Ljava/lang/String;

.field private static final TECH_GROUP_SELECT_REQ_CODE:I = 0x66

.field public static final TITLE:Ljava/lang/String; = "title"


# instance fields
.field private activityType:I

.field private adapter:Lcom/yanhua/femv2/adapter/RongContactListAdapter;

.field private contactInfoList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/ContactInfo;",
            ">;"
        }
    .end annotation
.end field

.field private listView:Landroid/widget/ListView;

.field private searchEt:Lcom/yanhua/femv2/ui/SearchEditText;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 41
    const-class v0, Lcom/yanhua/femv2/activity/RongContactListActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/RongContactListActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/RongContactListActivity;->contactInfoList:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/RongContactListActivity;)Lcom/yanhua/femv2/adapter/RongContactListAdapter;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/yanhua/femv2/activity/RongContactListActivity;->adapter:Lcom/yanhua/femv2/adapter/RongContactListAdapter;

    return-object p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/RongContactListActivity;)I
    .locals 0

    .line 40
    iget p0, p0, Lcom/yanhua/femv2/activity/RongContactListActivity;->activityType:I

    return p0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 40
    sget-object v0, Lcom/yanhua/femv2/activity/RongContactListActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/RongContactListActivity;)Ljava/util/List;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/yanhua/femv2/activity/RongContactListActivity;->contactInfoList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$302(Lcom/yanhua/femv2/activity/RongContactListActivity;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity;->contactInfoList:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/activity/RongContactListActivity;Z)Ljava/util/List;
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/RongContactListActivity;->getListData(Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/activity/RongContactListActivity;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/RongContactListActivity;->setTitleCanShowForContactInfoList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/activity/RongContactListActivity;Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/activity/RongContactListActivity;->filterContactInfoByName(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private filterContactInfoByName(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/ContactInfo;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/ContactInfo;",
            ">;"
        }
    .end annotation

    .line 256
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 257
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/tech/ContactInfo;

    .line 258
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 259
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private getContactGroupInfoList()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/ContactInfo;",
            ">;"
        }
    .end annotation

    .line 184
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 186
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isLogin()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 187
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->isUser()Z

    move-result v1

    if-nez v1, :cond_0

    .line 188
    new-instance v1, Lcom/yanhua/femv2/model/tech/ContactInfo;

    const v2, 0x7f1001bf

    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/RongContactListActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f0e002b

    .line 189
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-direct {v1, v5, v2, v3, v4}, Lcom/yanhua/femv2/model/tech/ContactInfo;-><init>(ILjava/lang/String;Ljava/lang/String;I)V

    .line 190
    invoke-virtual {v1, v5}, Lcom/yanhua/femv2/model/tech/ContactInfo;->setCount(I)V

    .line 191
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-object v0
.end method

.method private getContactUserInfoList(IZ)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ)",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/ContactInfo;",
            ">;"
        }
    .end annotation

    .line 233
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 234
    invoke-static {p1, p2}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->getFriendsSyn(IZ)Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 236
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    .line 237
    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 238
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 239
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 240
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/model/tech/UserInfo;

    .line 241
    new-instance v9, Lcom/yanhua/femv2/model/tech/ContactInfo;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/UserInfo;->getUserId()I

    move-result v4

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/UserInfo;->getNickName()Ljava/lang/String;

    move-result-object v5

    .line 242
    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/UserInfo;->getAvatar()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/UserInfo;->getAccount()Ljava/lang/String;

    move-result-object v8

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lcom/yanhua/femv2/model/tech/ContactInfo;-><init>(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 241
    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private getListData(Z)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/ContactInfo;",
            ">;"
        }
    .end annotation

    .line 165
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    if-nez v0, :cond_0

    const p1, 0x7f10005b

    .line 167
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/RongContactListActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    .line 170
    :cond_0
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v0

    invoke-direct {p0, v0, p1}, Lcom/yanhua/femv2/activity/RongContactListActivity;->getContactUserInfoList(IZ)Ljava/util/List;

    move-result-object p1

    .line 171
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/RongContactListActivity;->getContactGroupInfoList()Ljava/util/List;

    move-result-object v0

    .line 173
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/RongContactListActivity;->setTitleForContactInfoList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 174
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/RongContactListActivity;->resortContactInfo(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 175
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/RongContactListActivity;->setTitleCanShowForContactInfoList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 177
    iget-object v1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity;->contactInfoList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 178
    iget-object v1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity;->contactInfoList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 179
    iget-object v0, p0, Lcom/yanhua/femv2/activity/RongContactListActivity;->contactInfoList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 180
    iget-object p1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity;->contactInfoList:Ljava/util/List;

    return-object p1
.end method

.method private resortContactInfo(Ljava/util/List;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/ContactInfo;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/ContactInfo;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_6

    .line 266
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_1

    .line 268
    :cond_0
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/RongContactListActivity;->resortContactInfoByFirstChar(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 269
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 270
    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v3, 0x0

    .line 271
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/yanhua/femv2/model/tech/ContactInfo;

    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getFirstChar()C

    move-result v4

    .line 272
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/model/tech/ContactInfo;

    invoke-virtual {v3, v1}, Lcom/yanhua/femv2/model/tech/ContactInfo;->setShowTitle(Z)V

    .line 273
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/model/tech/ContactInfo;

    .line 274
    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getFirstChar()C

    move-result v5

    if-eq v4, v5, :cond_2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_2

    .line 275
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-le v4, v1, :cond_1

    .line 276
    invoke-direct {p0, v2}, Lcom/yanhua/femv2/activity/RongContactListActivity;->resortContactInfoByName(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 277
    :cond_1
    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 278
    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 279
    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getFirstChar()C

    move-result v4

    .line 281
    :cond_2
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 284
    :cond_3
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_5

    .line 285
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p1

    if-le p1, v1, :cond_4

    .line 286
    invoke-direct {p0, v2}, Lcom/yanhua/femv2/activity/RongContactListActivity;->resortContactInfoByName(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 287
    :cond_4
    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_5
    return-object v0

    :cond_6
    :goto_1
    return-object p1
.end method

.method private resortContactInfoByFirstChar(Ljava/util/List;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/ContactInfo;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/ContactInfo;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 304
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 306
    :cond_0
    new-instance v0, Lcom/yanhua/femv2/activity/RongContactListActivity$4;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/RongContactListActivity$4;-><init>(Lcom/yanhua/femv2/activity/RongContactListActivity;)V

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_1
    :goto_0
    return-object p1
.end method

.method private resortContactInfoByName(Ljava/util/List;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/ContactInfo;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/ContactInfo;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 293
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 295
    :cond_0
    new-instance v0, Lcom/yanhua/femv2/activity/RongContactListActivity$3;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/RongContactListActivity$3;-><init>(Lcom/yanhua/femv2/activity/RongContactListActivity;)V

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_1
    :goto_0
    return-object p1
.end method

.method private setSearchEditTextChangeListener(Landroid/widget/EditText;)V
    .locals 1

    .line 345
    new-instance v0, Lcom/yanhua/femv2/activity/RongContactListActivity$5;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/RongContactListActivity$5;-><init>(Lcom/yanhua/femv2/activity/RongContactListActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-void
.end method

.method private setTitleCanShowForContactInfoList(Ljava/util/List;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/ContactInfo;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/ContactInfo;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_3

    .line 328
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 330
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/model/tech/ContactInfo;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getFirstChar()C

    move-result v2

    .line 331
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/model/tech/ContactInfo;

    invoke-virtual {v3, v1}, Lcom/yanhua/femv2/model/tech/ContactInfo;->setShowTitle(Z)V

    .line 332
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/yanhua/femv2/model/tech/ContactInfo;

    .line 334
    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getFirstChar()C

    move-result v5

    if-eq v2, v5, :cond_2

    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getType()I

    move-result v5

    if-nez v5, :cond_2

    .line 335
    invoke-virtual {v4, v1}, Lcom/yanhua/femv2/model/tech/ContactInfo;->setShowTitle(Z)V

    .line 336
    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getFirstChar()C

    move-result v2

    goto :goto_0

    .line 337
    :cond_2
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    if-eq v5, v4, :cond_1

    .line 338
    invoke-virtual {v4, v0}, Lcom/yanhua/femv2/model/tech/ContactInfo;->setShowTitle(Z)V

    goto :goto_0

    :cond_3
    :goto_1
    return-object p1
.end method

.method private setTitleForContactInfoList(Ljava/util/List;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/ContactInfo;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/ContactInfo;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 315
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_1

    .line 317
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/tech/ContactInfo;

    .line 319
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getType()I

    move-result v2

    if-nez v2, :cond_1

    .line 320
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/yanhua/femv2/utils/GetInitial;->getGBKpy(Ljava/lang/String;Ljava/lang/String;)C

    move-result v2

    .line 321
    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/model/tech/ContactInfo;->setFirstChar(C)V

    goto :goto_0

    :cond_2
    :goto_1
    return-object p1
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    const/4 v0, -0x1

    if-ne v0, p2, :cond_1

    const/16 v1, 0x64

    if-ne v1, p1, :cond_1

    const/4 p1, 0x1

    .line 138
    iget p2, p0, Lcom/yanhua/femv2/activity/RongContactListActivity;->activityType:I

    if-ne p1, p2, :cond_0

    .line 139
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string p2, "select_id_key"

    .line 140
    invoke-virtual {p3, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, p2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "select_name_key"

    .line 141
    invoke-virtual {p3, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p2, 0x0

    const-string p3, "select_conversation_type_key"

    .line 142
    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 143
    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/activity/RongContactListActivity;->setResult(ILandroid/content/Intent;)V

    .line 144
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/RongContactListActivity;->finish()V

    :cond_0
    return-void

    .line 152
    :cond_1
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 156
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/RongContactListActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 69
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0048

    .line 70
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/RongContactListActivity;->setContentView(I)V

    const p1, 0x7f090047

    const/4 v0, 0x0

    .line 75
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/RongContactListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/RongContactListActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "title"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 76
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/RongContactListActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v1, "activity_type_key"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity;->activityType:I

    const/4 p1, 0x1

    .line 77
    iget v1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity;->activityType:I

    if-ne p1, v1, :cond_0

    .line 78
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/RongContactListActivity;->setResult(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 80
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    const p1, 0x7f090163

    .line 82
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/RongContactListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/ui/SearchEditText;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity;->searchEt:Lcom/yanhua/femv2/ui/SearchEditText;

    .line 83
    iget-object p1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity;->searchEt:Lcom/yanhua/femv2/ui/SearchEditText;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/RongContactListActivity;->setSearchEditTextChangeListener(Landroid/widget/EditText;)V

    const p1, 0x7f090236

    .line 85
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/RongContactListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity;->listView:Landroid/widget/ListView;

    .line 86
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/RongContactListActivity;->getListData(Z)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity;->contactInfoList:Ljava/util/List;

    .line 87
    new-instance p1, Lcom/yanhua/femv2/adapter/RongContactListAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/RongContactListActivity;->contactInfoList:Ljava/util/List;

    invoke-direct {p1, p0, v0}, Lcom/yanhua/femv2/adapter/RongContactListAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity;->adapter:Lcom/yanhua/femv2/adapter/RongContactListAdapter;

    .line 88
    iget-object p1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity;->listView:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/RongContactListActivity;->adapter:Lcom/yanhua/femv2/adapter/RongContactListAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 89
    iget-object p1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity;->listView:Landroid/widget/ListView;

    new-instance v0, Lcom/yanhua/femv2/activity/RongContactListActivity$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/RongContactListActivity$1;-><init>(Lcom/yanhua/femv2/activity/RongContactListActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 121
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/activity/RongContactListActivity$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/RongContactListActivity$2;-><init>(Lcom/yanhua/femv2/activity/RongContactListActivity;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
