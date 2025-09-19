.class public Lcom/yanhua/femv2/utils/IntentWrapper;
.super Ljava/lang/Object;
.source "IntentWrapper.java"


# static fields
.field protected static final ALL:I = 0xc8

.field protected static final COOLPAD:I = 0x71

.field protected static final DOZE:I = 0x62

.field protected static final GIONEE:I = 0x6e

.field protected static final HUAWEI:I = 0x63

.field protected static final HUAWEI_GOD:I = 0x64

.field protected static final LENOVO:I = 0x72

.field protected static final LENOVO_GOD:I = 0x73

.field protected static final LETV:I = 0x6f

.field protected static final LETV_GOD:I = 0x70

.field protected static final MEIZU:I = 0x68

.field protected static final MEIZU_GOD:I = 0x69

.field protected static final NOTIFICATION:I = 0x61

.field protected static final OPPO:I = 0x6a

.field protected static final OPPO_NEW:I = 0xc9

.field protected static final OPPO_OLD:I = 0x6c

.field protected static final SAMSUNG_L:I = 0x67

.field protected static final SAMSUNG_M:I = 0x6b

.field protected static final VIVO_GOD:I = 0x6d

.field protected static final XIAOMI:I = 0x65

.field protected static final XIAOMI_GOD:I = 0x66

.field protected static final ZTE:I = 0x74

.field protected static final ZTE_GOD:I = 0x75

.field public static mContent:Ljava/lang/String;

.field public static mContext:Landroid/content/Context;

.field private static mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

.field public static mTitle:Ljava/lang/String;

.field protected static sApplicationName:Ljava/lang/String;

.field protected static sIntentWrapperList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/utils/IntentWrapper;",
            ">;"
        }
    .end annotation
.end field

.field public static showed:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/utils/IntentWrapper;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field protected intent:Landroid/content/Intent;

.field protected type:I


# direct methods
.method protected constructor <init>(Landroid/content/Intent;I)V
    .locals 0

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    iput-object p1, p0, Lcom/yanhua/femv2/utils/IntentWrapper;->intent:Landroid/content/Intent;

    .line 95
    iput p2, p0, Lcom/yanhua/femv2/utils/IntentWrapper;->type:I

    return-void
.end method

.method static synthetic access$000()Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;
    .locals 1

    .line 25
    sget-object v0, Lcom/yanhua/femv2/utils/IntentWrapper;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    return-object v0
.end method

.method public static getApplicationName()Ljava/lang/String;
    .locals 3

    .line 233
    sget-object v0, Lcom/yanhua/femv2/utils/IntentWrapper;->sApplicationName:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 237
    :try_start_0
    sget-object v0, Lcom/yanhua/femv2/utils/IntentWrapper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 238
    sget-object v1, Lcom/yanhua/femv2/utils/IntentWrapper;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 239
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/utils/IntentWrapper;->sApplicationName:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 241
    invoke-virtual {v0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    .line 242
    sget-object v0, Lcom/yanhua/femv2/utils/IntentWrapper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/utils/IntentWrapper;->sApplicationName:Ljava/lang/String;

    .line 245
    :cond_0
    :goto_0
    sget-object v0, Lcom/yanhua/femv2/utils/IntentWrapper;->sApplicationName:Ljava/lang/String;

    return-object v0
.end method

.method public static getIntentWrapperList()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/utils/IntentWrapper;",
            ">;"
        }
    .end annotation

    .line 104
    sget-object v0, Lcom/yanhua/femv2/utils/IntentWrapper;->sIntentWrapperList:Ljava/util/List;

    if-nez v0, :cond_2

    .line 105
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/utils/IntentWrapper;->sIntentWrapperList:Ljava/util/List;

    .line 107
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_0

    .line 108
    sget-object v0, Lcom/yanhua/femv2/utils/IntentWrapper;->mContext:Landroid/content/Context;

    const-string v1, "power"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 109
    sget-object v1, Lcom/yanhua/femv2/utils/IntentWrapper;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 111
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 112
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 113
    sget-object v1, Lcom/yanhua/femv2/utils/IntentWrapper;->sIntentWrapperList:Ljava/util/List;

    new-instance v2, Lcom/yanhua/femv2/utils/IntentWrapper;

    const/16 v3, 0x62

    invoke-direct {v2, v0, v3}, Lcom/yanhua/femv2/utils/IntentWrapper;-><init>(Landroid/content/Intent;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 118
    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "huawei.intent.action.HSM_BOOTAPP_MANAGER"

    .line 119
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 120
    sget-object v1, Lcom/yanhua/femv2/utils/IntentWrapper;->sIntentWrapperList:Ljava/util/List;

    new-instance v2, Lcom/yanhua/femv2/utils/IntentWrapper;

    const/16 v3, 0x63

    invoke-direct {v2, v0, v3}, Lcom/yanhua/femv2/utils/IntentWrapper;-><init>(Landroid/content/Intent;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 128
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "miui.intent.action.OP_AUTO_START"

    .line 129
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.category.DEFAULT"

    .line 130
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 131
    sget-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->sIntentWrapperList:Ljava/util/List;

    new-instance v3, Lcom/yanhua/femv2/utils/IntentWrapper;

    const/16 v4, 0x65

    invoke-direct {v3, v0, v4}, Lcom/yanhua/femv2/utils/IntentWrapper;-><init>(Landroid/content/Intent;I)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 134
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 135
    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "com.miui.powerkeeper"

    const-string v4, "com.miui.powerkeeper.ui.HiddenAppsConfigActivity"

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 136
    sget-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "package_name"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 137
    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "package_label"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 138
    sget-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->sIntentWrapperList:Ljava/util/List;

    new-instance v3, Lcom/yanhua/femv2/utils/IntentWrapper;

    const/16 v4, 0x66

    invoke-direct {v3, v0, v4}, Lcom/yanhua/femv2/utils/IntentWrapper;-><init>(Landroid/content/Intent;I)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 141
    sget-object v0, Lcom/yanhua/femv2/utils/IntentWrapper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v2, "com.samsung.android.sm"

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 142
    sget-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->sIntentWrapperList:Ljava/util/List;

    new-instance v3, Lcom/yanhua/femv2/utils/IntentWrapper;

    const/16 v4, 0x67

    invoke-direct {v3, v0, v4}, Lcom/yanhua/femv2/utils/IntentWrapper;-><init>(Landroid/content/Intent;I)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 145
    :cond_1
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 146
    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "com.samsung.android.sm_cn"

    const-string v4, "com.samsung.android.sm.ui.battery.BatteryActivity"

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 147
    sget-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->sIntentWrapperList:Ljava/util/List;

    new-instance v3, Lcom/yanhua/femv2/utils/IntentWrapper;

    const/16 v4, 0x6b

    invoke-direct {v3, v0, v4}, Lcom/yanhua/femv2/utils/IntentWrapper;-><init>(Landroid/content/Intent;I)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 150
    new-instance v0, Landroid/content/Intent;

    const-string v2, "com.meizu.safe.security.SHOW_APPSEC"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 151
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 152
    sget-object v1, Lcom/yanhua/femv2/utils/IntentWrapper;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "packageName"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 153
    sget-object v1, Lcom/yanhua/femv2/utils/IntentWrapper;->sIntentWrapperList:Ljava/util/List;

    new-instance v2, Lcom/yanhua/femv2/utils/IntentWrapper;

    const/16 v3, 0x68

    invoke-direct {v2, v0, v3}, Lcom/yanhua/femv2/utils/IntentWrapper;-><init>(Landroid/content/Intent;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 156
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 157
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.meizu.safe"

    const-string v3, "com.meizu.safe.powerui.PowerAppPermissionActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 158
    sget-object v1, Lcom/yanhua/femv2/utils/IntentWrapper;->sIntentWrapperList:Ljava/util/List;

    new-instance v2, Lcom/yanhua/femv2/utils/IntentWrapper;

    const/16 v3, 0x69

    invoke-direct {v2, v0, v3}, Lcom/yanhua/femv2/utils/IntentWrapper;-><init>(Landroid/content/Intent;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 161
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 162
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.oplus.battery"

    const-string v3, "com.oplus.powermanager.fuelgaue.PowerControlActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 163
    sget-object v1, Lcom/yanhua/femv2/utils/IntentWrapper;->sIntentWrapperList:Ljava/util/List;

    new-instance v2, Lcom/yanhua/femv2/utils/IntentWrapper;

    const/16 v3, 0xc9

    invoke-direct {v2, v0, v3}, Lcom/yanhua/femv2/utils/IntentWrapper;-><init>(Landroid/content/Intent;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 166
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 167
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.coloros.safecenter"

    const-string v3, "com.coloros.safecenter.permission.startup.StartupAppListActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 168
    sget-object v1, Lcom/yanhua/femv2/utils/IntentWrapper;->sIntentWrapperList:Ljava/util/List;

    new-instance v2, Lcom/yanhua/femv2/utils/IntentWrapper;

    const/16 v3, 0x6a

    invoke-direct {v2, v0, v3}, Lcom/yanhua/femv2/utils/IntentWrapper;-><init>(Landroid/content/Intent;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 171
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 172
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.coloros.oppoguardelf"

    const-string v3, "com.coloros.powermanager.fuelgaue.PowerUsageModelActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 173
    sget-object v1, Lcom/yanhua/femv2/utils/IntentWrapper;->sIntentWrapperList:Ljava/util/List;

    new-instance v2, Lcom/yanhua/femv2/utils/IntentWrapper;

    const/16 v3, 0x6c

    invoke-direct {v2, v0, v3}, Lcom/yanhua/femv2/utils/IntentWrapper;-><init>(Landroid/content/Intent;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 176
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 177
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.vivo.abe"

    const-string v3, "com.vivo.applicationbehaviorengine.ui.ExcessivePowerManagerActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 178
    sget-object v1, Lcom/yanhua/femv2/utils/IntentWrapper;->sIntentWrapperList:Ljava/util/List;

    new-instance v2, Lcom/yanhua/femv2/utils/IntentWrapper;

    const/16 v3, 0x6d

    invoke-direct {v2, v0, v3}, Lcom/yanhua/femv2/utils/IntentWrapper;-><init>(Landroid/content/Intent;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 181
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 182
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.gionee.softmanager"

    const-string v3, "com.gionee.softmanager.MainActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 183
    sget-object v1, Lcom/yanhua/femv2/utils/IntentWrapper;->sIntentWrapperList:Ljava/util/List;

    new-instance v2, Lcom/yanhua/femv2/utils/IntentWrapper;

    const/16 v3, 0x6e

    invoke-direct {v2, v0, v3}, Lcom/yanhua/femv2/utils/IntentWrapper;-><init>(Landroid/content/Intent;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 186
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 187
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.letv.android.letvsafe"

    const-string v3, "com.letv.android.letvsafe.AutobootManageActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 188
    sget-object v1, Lcom/yanhua/femv2/utils/IntentWrapper;->sIntentWrapperList:Ljava/util/List;

    new-instance v3, Lcom/yanhua/femv2/utils/IntentWrapper;

    const/16 v4, 0x6f

    invoke-direct {v3, v0, v4}, Lcom/yanhua/femv2/utils/IntentWrapper;-><init>(Landroid/content/Intent;I)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 191
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 192
    new-instance v1, Landroid/content/ComponentName;

    const-string v3, "com.letv.android.letvsafe.BackgroundAppManageActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 193
    sget-object v1, Lcom/yanhua/femv2/utils/IntentWrapper;->sIntentWrapperList:Ljava/util/List;

    new-instance v2, Lcom/yanhua/femv2/utils/IntentWrapper;

    const/16 v3, 0x70

    invoke-direct {v2, v0, v3}, Lcom/yanhua/femv2/utils/IntentWrapper;-><init>(Landroid/content/Intent;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 196
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 197
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.yulong.android.security"

    const-string v3, "com.yulong.android.seccenter.tabbarmain"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 198
    sget-object v1, Lcom/yanhua/femv2/utils/IntentWrapper;->sIntentWrapperList:Ljava/util/List;

    new-instance v2, Lcom/yanhua/femv2/utils/IntentWrapper;

    const/16 v3, 0x71

    invoke-direct {v2, v0, v3}, Lcom/yanhua/femv2/utils/IntentWrapper;-><init>(Landroid/content/Intent;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 201
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 202
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.lenovo.security"

    const-string v3, "com.lenovo.security.purebackground.PureBackgroundActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 203
    sget-object v1, Lcom/yanhua/femv2/utils/IntentWrapper;->sIntentWrapperList:Ljava/util/List;

    new-instance v2, Lcom/yanhua/femv2/utils/IntentWrapper;

    const/16 v3, 0x72

    invoke-direct {v2, v0, v3}, Lcom/yanhua/femv2/utils/IntentWrapper;-><init>(Landroid/content/Intent;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 206
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 207
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.lenovo.powersetting"

    const-string v3, "com.lenovo.powersetting.ui.Settings$HighPowerApplicationsActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 208
    sget-object v1, Lcom/yanhua/femv2/utils/IntentWrapper;->sIntentWrapperList:Ljava/util/List;

    new-instance v2, Lcom/yanhua/femv2/utils/IntentWrapper;

    const/16 v3, 0x73

    invoke-direct {v2, v0, v3}, Lcom/yanhua/femv2/utils/IntentWrapper;-><init>(Landroid/content/Intent;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 211
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 212
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.zte.heartyservice"

    const-string v3, "com.zte.heartyservice.autorun.AppAutoRunManager"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 213
    sget-object v1, Lcom/yanhua/femv2/utils/IntentWrapper;->sIntentWrapperList:Ljava/util/List;

    new-instance v3, Lcom/yanhua/femv2/utils/IntentWrapper;

    const/16 v4, 0x74

    invoke-direct {v3, v0, v4}, Lcom/yanhua/femv2/utils/IntentWrapper;-><init>(Landroid/content/Intent;I)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 216
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 217
    new-instance v1, Landroid/content/ComponentName;

    const-string v3, "com.zte.heartyservice.setting.ClearAppSettingsActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 218
    sget-object v1, Lcom/yanhua/femv2/utils/IntentWrapper;->sIntentWrapperList:Ljava/util/List;

    new-instance v2, Lcom/yanhua/femv2/utils/IntentWrapper;

    const/16 v3, 0x75

    invoke-direct {v2, v0, v3}, Lcom/yanhua/femv2/utils/IntentWrapper;-><init>(Landroid/content/Intent;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 227
    :cond_2
    sget-object v0, Lcom/yanhua/femv2/utils/IntentWrapper;->sIntentWrapperList:Ljava/util/List;

    return-object v0
.end method

.method public static init(Landroid/content/Context;)V
    .locals 1

    .line 99
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/utils/IntentWrapper;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    .line 100
    sput-object p0, Lcom/yanhua/femv2/utils/IntentWrapper;->mContext:Landroid/content/Context;

    return-void
.end method

.method public static onBackPressed(Landroid/app/Activity;)V
    .locals 2

    .line 448
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.HOME"

    .line 449
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 450
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static showDialog(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/utils/IntentWrapper;Landroid/app/Activity;)V
    .locals 2

    .line 414
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;

    invoke-direct {v0, p3}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 415
    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;

    move-result-object p0

    .line 416
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->setTvContent(Ljava/lang/CharSequence;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;

    move-result-object p0

    const/4 p1, 0x1

    .line 417
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->setTvContent(Z)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;

    move-result-object p0

    .line 418
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->sheCheckboxShowState(Z)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;

    move-result-object p0

    sget-object p1, Lcom/yanhua/femv2/utils/IntentWrapper;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    const-string v0, "software_self_start"

    const/4 v1, 0x0

    .line 419
    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;Z)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->setCheckBoxStatus(Z)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;

    move-result-object p0

    new-instance p1, Lcom/yanhua/femv2/utils/IntentWrapper$3;

    invoke-direct {p1}, Lcom/yanhua/femv2/utils/IntentWrapper$3;-><init>()V

    .line 420
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->setCheckClickListener(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnCheckClickListener;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;

    move-result-object p0

    const p1, 0x7f060046

    .line 426
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->setTitleTextColor(I)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;

    move-result-object p0

    new-instance p1, Lcom/yanhua/femv2/utils/IntentWrapper$2;

    invoke-direct {p1, p2, p3}, Lcom/yanhua/femv2/utils/IntentWrapper$2;-><init>(Lcom/yanhua/femv2/utils/IntentWrapper;Landroid/app/Activity;)V

    const-string p3, "\u786e\u5b9a"

    .line 427
    invoke-virtual {p0, p3, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->setPositiveButton(Ljava/lang/String;Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnSureClickListener;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;

    move-result-object p0

    new-instance p1, Lcom/yanhua/femv2/utils/IntentWrapper$1;

    invoke-direct {p1}, Lcom/yanhua/femv2/utils/IntentWrapper$1;-><init>()V

    const-string p3, "\u53d6\u6d88"

    .line 434
    invoke-virtual {p0, p3, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->setNegativeButton(Ljava/lang/String;Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnNegativeClickListener;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;

    move-result-object p0

    .line 439
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->create()Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    move-result-object p0

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->show()V

    .line 441
    sget-object p0, Lcom/yanhua/femv2/utils/IntentWrapper;->showed:Ljava/util/List;

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static whiteListMatters(Landroid/app/Activity;Ljava/lang/String;)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/utils/IntentWrapper;",
            ">;"
        }
    .end annotation

    .line 254
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/utils/IntentWrapper;->showed:Ljava/util/List;

    if-nez p1, :cond_0

    const-string p1, "\u6838\u5fc3\u670d\u52a1\u7684\u6301\u7eed\u8fd0\u884c"

    .line 257
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getIntentWrapperList()Ljava/util/List;

    move-result-object v0

    .line 258
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    :pswitch_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/utils/IntentWrapper;

    .line 260
    invoke-virtual {v1}, Lcom/yanhua/femv2/utils/IntentWrapper;->doesActivityExists()Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_0

    .line 261
    :cond_2
    iget v2, v1, Lcom/yanhua/femv2/utils/IntentWrapper;->type:I

    const/16 v3, 0x62

    const-string v4, "\u9700\u8981 "

    if-eq v2, v3, :cond_5

    const/16 v3, 0x63

    const-string v5, " \u5bf9\u5e94\u7684\u5f00\u5173\u6253\u5f00\u3002"

    const-string v6, "\u9700\u8981\u5141\u8bb8 "

    if-eq v2, v3, :cond_4

    const-string v3, " \u52a0\u5165\u5230\u81ea\u542f\u52a8\u767d\u540d\u5355\u3002\n\n\u8bf7\u70b9\u51fb[\u786e\u5b9a]\uff0c\u5728\u5f39\u51fa\u7684\u5e94\u7528\u8be6\u60c5\u9875\u9762\u9009\u62e9[\u8017\u7535\u7ba1\u7406]\uff0c\u5c06[\u5141\u8bb8\u5b8c\u5168\u540e\u53f0\u884c\u4e3a]\u5bf9\u5e94\u7684\u5f00\u5173\u6253\u5f00\u3002"

    const/16 v7, 0xc9

    const-string v8, " \u7684\u540e\u53f0\u8fd0\u884c"

    if-eq v2, v7, :cond_3

    const-string v7, " \u5bf9\u5e94\u7684\u5f00\u5173\u5173\u95ed\u3002"

    const-string v9, " \u7684\u81ea\u542f\u52a8"

    const-string v10, "\u9700\u8981\u5173\u95ed "

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    .line 284
    :pswitch_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u9700\u8981\u52a0\u5165\u9501\u5c4f\u6e05\u7406\u767d\u540d\u5355"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    .line 285
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u52a0\u5165\u5230\u9501\u5c4f\u6e05\u7406\u767d\u540d\u5355\u3002\n\n\u8bf7\u70b9\u51fb[\u786e\u5b9a]\uff0c\u5728\u5f39\u51fa\u7684[\u9501\u5c4f\u6e05\u7406]\u5217\u8868\u4e2d\uff0c\u5c06 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 286
    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    .line 287
    sget-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    sget-object v3, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    invoke-static {v2, v3, v1, p0}, Lcom/yanhua/femv2/utils/IntentWrapper;->showDialog(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/utils/IntentWrapper;Landroid/app/Activity;)V

    goto :goto_0

    .line 390
    :pswitch_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u7684\u540e\u53f0\u8017\u7535\u4f18\u5316"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    .line 391
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u7684\u540e\u53f0\u8017\u7535\u4f18\u5316\u3002\n\n\u8bf7\u70b9\u51fb[\u786e\u5b9a]\uff0c\u5728\u5f39\u51fa\u7684[\u540e\u53f0\u8017\u7535\u4f18\u5316]\u4e2d\uff0c\u5c06 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 392
    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    .line 393
    sget-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    sget-object v3, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    invoke-static {v2, v3, v1, p0}, Lcom/yanhua/femv2/utils/IntentWrapper;->showDialog(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/utils/IntentWrapper;Landroid/app/Activity;)V

    goto/16 :goto_0

    .line 382
    :pswitch_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    .line 383
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u7684\u540e\u53f0\u81ea\u542f\u3001\u540e\u53f0 GPS \u548c\u540e\u53f0\u8fd0\u884c\u3002\n\n\u8bf7\u70b9\u51fb[\u786e\u5b9a]\uff0c\u5728\u5f39\u51fa\u7684[\u540e\u53f0\u7ba1\u7406]\u4e2d\uff0c\u5206\u522b\u627e\u5230[\u540e\u53f0\u81ea\u542f]\u3001[\u540e\u53f0 GPS]\u548c[\u540e\u53f0\u8fd0\u884c]\uff0c\u5c06 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 384
    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    .line 385
    sget-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    sget-object v3, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    invoke-static {v2, v3, v1, p0}, Lcom/yanhua/femv2/utils/IntentWrapper;->showDialog(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/utils/IntentWrapper;Landroid/app/Activity;)V

    goto/16 :goto_0

    .line 353
    :pswitch_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    .line 354
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u7684\u81ea\u542f\u52a8\u3002\n\n\u8bf7\u70b9\u51fb[\u786e\u5b9a]\uff0c\u5728\u5f39\u51fa\u7684[\u9177\u7ba1\u5bb6]\u4e2d\uff0c\u627e\u5230[\u8f6f\u4ef6\u7ba1\u7406]->[\u81ea\u542f\u52a8\u7ba1\u7406]\uff0c\u53d6\u6d88\u52fe\u9009 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 355
    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\uff0c\u5c06 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 356
    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u7684\u72b6\u6001\u6539\u4e3a[\u5df2\u5141\u8bb8]\u3002"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    .line 357
    sget-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    sget-object v3, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    invoke-static {v2, v3, v1, p0}, Lcom/yanhua/femv2/utils/IntentWrapper;->showDialog(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/utils/IntentWrapper;Landroid/app/Activity;)V

    goto/16 :goto_0

    .line 375
    :pswitch_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u9700\u8981\u7981\u6b62 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u88ab\u81ea\u52a8\u6e05\u7406"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    .line 376
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u88ab\u81ea\u52a8\u6e05\u7406\u3002\n\n\u8bf7\u70b9\u51fb[\u786e\u5b9a]\uff0c\u5728\u5f39\u51fa\u7684[\u5e94\u7528\u4fdd\u62a4]\u4e2d\uff0c\u5c06 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 377
    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    .line 378
    sget-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    sget-object v3, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    invoke-static {v2, v3, v1, p0}, Lcom/yanhua/femv2/utils/IntentWrapper;->showDialog(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/utils/IntentWrapper;Landroid/app/Activity;)V

    goto/16 :goto_0

    .line 368
    :pswitch_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u9700\u8981\u52a0\u5165\u5e94\u7528\u81ea\u542f\u548c\u7eff\u8272\u540e\u53f0\u767d\u540d\u5355"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    .line 369
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u7684\u81ea\u542f\u52a8\u548c\u540e\u53f0\u8fd0\u884c\u3002\n\n\u8bf7\u70b9\u51fb[\u786e\u5b9a]\uff0c\u5728\u5f39\u51fa\u7684[\u7cfb\u7edf\u7ba1\u5bb6]\u4e2d\uff0c\u5206\u522b\u627e\u5230[\u5e94\u7528\u7ba1\u7406]->[\u5e94\u7528\u81ea\u542f]\u548c[\u7eff\u8272\u540e\u53f0]->[\u6e05\u7406\u767d\u540d\u5355]\uff0c\u5c06 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 370
    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u6dfb\u52a0\u5230\u767d\u540d\u5355\u3002"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    .line 371
    sget-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    sget-object v3, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    invoke-static {v2, v3, v1, p0}, Lcom/yanhua/femv2/utils/IntentWrapper;->showDialog(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/utils/IntentWrapper;Landroid/app/Activity;)V

    goto/16 :goto_0

    .line 361
    :pswitch_7
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    .line 362
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u5728\u540e\u53f0\u9ad8\u8017\u7535\u65f6\u8fd0\u884c\u3002\n\n\u8bf7\u70b9\u51fb[\u786e\u5b9a]\uff0c\u5728\u5f39\u51fa\u7684[\u540e\u53f0\u9ad8\u8017\u7535]\u4e2d\uff0c\u5c06 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 363
    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    .line 364
    sget-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    sget-object v3, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    invoke-static {v2, v3, v1, p0}, Lcom/yanhua/femv2/utils/IntentWrapper;->showDialog(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/utils/IntentWrapper;Landroid/app/Activity;)V

    goto/16 :goto_0

    .line 330
    :pswitch_8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    .line 331
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u52a0\u5165\u5230\u81ea\u542f\u52a8\u767d\u540d\u5355\u3002\n\n\u8bf7\u70b9\u51fb[\u786e\u5b9a]\uff0c\u5728\u5f39\u51fa\u7684[\u81ea\u542f\u52a8\u7ba1\u7406]\u4e2d\uff0c\u5c06 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 332
    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    .line 333
    sget-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    sget-object v3, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    invoke-static {v2, v3, v1, p0}, Lcom/yanhua/femv2/utils/IntentWrapper;->showDialog(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/utils/IntentWrapper;Landroid/app/Activity;)V

    goto/16 :goto_0

    .line 305
    :pswitch_9
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    .line 306
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u5728\u5c4f\u5e55\u5173\u95ed\u65f6\u7ee7\u7eed\u8fd0\u884c\u3002\n\n\u8bf7\u70b9\u51fb[\u786e\u5b9a]\uff0c\u5728\u5f39\u51fa\u7684[\u7535\u6c60]\u9875\u9762\u4e2d\uff0c\u70b9\u51fb[\u672a\u76d1\u89c6\u7684\u5e94\u7528\u7a0b\u5e8f]->[\u6dfb\u52a0\u5e94\u7528\u7a0b\u5e8f]\uff0c\u52fe\u9009 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 307
    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\uff0c\u7136\u540e\u70b9\u51fb[\u5b8c\u6210]\u3002"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    .line 308
    sget-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    sget-object v3, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    invoke-static {v2, v3, v1, p0}, Lcom/yanhua/femv2/utils/IntentWrapper;->showDialog(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/utils/IntentWrapper;Landroid/app/Activity;)V

    goto/16 :goto_0

    .line 336
    :pswitch_a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    .line 337
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    .line 339
    sget-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    sget-object v3, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    invoke-static {v2, v3, v1, p0}, Lcom/yanhua/femv2/utils/IntentWrapper;->showDialog(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/utils/IntentWrapper;Landroid/app/Activity;)V

    goto/16 :goto_0

    .line 319
    :pswitch_b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u9700\u8981\u5728\u5f85\u673a\u65f6\u4fdd\u6301\u8fd0\u884c"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    .line 320
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u5728\u5f85\u673a\u65f6\u4fdd\u6301\u8fd0\u884c\u3002\n\n\u8bf7\u70b9\u51fb[\u786e\u5b9a]\uff0c\u5728\u5f39\u51fa\u7684[\u5f85\u673a\u8017\u7535\u7ba1\u7406]\u4e2d\uff0c\u5c06 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 321
    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    .line 322
    sget-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    sget-object v3, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    invoke-static {v2, v3, v1, p0}, Lcom/yanhua/femv2/utils/IntentWrapper;->showDialog(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/utils/IntentWrapper;Landroid/app/Activity;)V

    goto/16 :goto_0

    .line 312
    :pswitch_c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u4fdd\u6301\u540e\u53f0\u8fd0\u884c"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    .line 313
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u4fdd\u6301\u540e\u53f0\u8fd0\u884c\u3002\n\n\u8bf7\u70b9\u51fb[\u786e\u5b9a]\uff0c\u5728\u5f39\u51fa\u7684\u5e94\u7528\u4fe1\u606f\u754c\u9762\u4e2d\uff0c\u5c06[\u540e\u53f0\u7ba1\u7406]\u9009\u9879\u66f4\u6539\u4e3a[\u4fdd\u6301\u540e\u53f0\u8fd0\u884c]\u3002"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    .line 315
    sget-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    sget-object v3, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    invoke-static {v2, v3, v1, p0}, Lcom/yanhua/femv2/utils/IntentWrapper;->showDialog(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/utils/IntentWrapper;Landroid/app/Activity;)V

    goto/16 :goto_0

    .line 298
    :pswitch_d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    .line 299
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u5728\u5c4f\u5e55\u5173\u95ed\u65f6\u7ee7\u7eed\u8fd0\u884c\u3002\n\n\u8bf7\u70b9\u51fb[\u786e\u5b9a]\uff0c\u5728\u5f39\u51fa\u7684[\u667a\u80fd\u7ba1\u7406\u5668]\u4e2d\uff0c\u70b9\u51fb[\u5185\u5b58]\uff0c\u9009\u62e9[\u81ea\u542f\u52a8\u5e94\u7528\u7a0b\u5e8f]\u9009\u9879\u5361\uff0c\u5c06 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 300
    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    .line 301
    sget-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    sget-object v3, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    invoke-static {v2, v3, v1, p0}, Lcom/yanhua/femv2/utils/IntentWrapper;->showDialog(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/utils/IntentWrapper;Landroid/app/Activity;)V

    goto/16 :goto_0

    .line 291
    :pswitch_e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u7684\u795e\u9690\u6a21\u5f0f"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    .line 292
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u7684\u795e\u9690\u6a21\u5f0f\u3002\n\n\u8bf7\u70b9\u51fb[\u786e\u5b9a]\uff0c\u5728\u5f39\u51fa\u7684 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 293
    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u795e\u9690\u6a21\u5f0f\u8bbe\u7f6e\u4e2d\uff0c\u9009\u62e9[\u65e0\u9650\u5236]\u3002"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    .line 294
    sget-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    sget-object v3, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    invoke-static {v2, v3, v1, p0}, Lcom/yanhua/femv2/utils/IntentWrapper;->showDialog(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/utils/IntentWrapper;Landroid/app/Activity;)V

    goto/16 :goto_0

    .line 343
    :cond_3
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 344
    sget-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x0

    const-string v9, "package"

    invoke-static {v9, v2, v5}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 345
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 346
    new-instance v2, Lcom/yanhua/femv2/utils/IntentWrapper;

    invoke-direct {v2, v1, v7}, Lcom/yanhua/femv2/utils/IntentWrapper;-><init>(Landroid/content/Intent;I)V

    .line 347
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    .line 348
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    .line 350
    sget-object v1, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    sget-object v3, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    invoke-static {v1, v3, v2, p0}, Lcom/yanhua/femv2/utils/IntentWrapper;->showDialog(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/utils/IntentWrapper;Landroid/app/Activity;)V

    goto/16 :goto_0

    .line 277
    :cond_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u81ea\u52a8\u542f\u52a8"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    .line 278
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u7684\u81ea\u52a8\u542f\u52a8\u3002\n\n\u8bf7\u70b9\u51fb[\u786e\u5b9a]\uff0c\u5728\u5f39\u51fa\u7684[\u81ea\u542f\u7ba1\u7406]\u4e2d\uff0c\u5c06 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 279
    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    .line 280
    sget-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    sget-object v3, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    invoke-static {v2, v3, v1, p0}, Lcom/yanhua/femv2/utils/IntentWrapper;->showDialog(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/utils/IntentWrapper;Landroid/app/Activity;)V

    goto/16 :goto_0

    .line 264
    :cond_5
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x18

    if-lt v2, v3, :cond_1

    const-string v2, "power"

    .line 265
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PowerManager;

    .line 266
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    goto/16 :goto_0

    .line 268
    :cond_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u9700\u8981\u5ffd\u7565 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u7684\u7535\u6c60\u4f18\u5316"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    .line 269
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/IntentWrapper;->getApplicationName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u52a0\u5165\u5230\u7535\u6c60\u4f18\u5316\u7684\u5ffd\u7565\u540d\u5355\u3002\n\n\u8bf7\u70b9\u51fb[\u786e\u5b9a]\uff0c\u5728\u5f39\u51fa\u7684[\u5ffd\u7565\u7535\u6c60\u4f18\u5316]\u5bf9\u8bdd\u6846\u4e2d\uff0c\u9009\u62e9[\u662f]\u3002"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    .line 271
    sget-object v2, Lcom/yanhua/femv2/utils/IntentWrapper;->mTitle:Ljava/lang/String;

    sget-object v3, Lcom/yanhua/femv2/utils/IntentWrapper;->mContent:Ljava/lang/String;

    invoke-static {v2, v3, v1, p0}, Lcom/yanhua/femv2/utils/IntentWrapper;->showDialog(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/femv2/utils/IntentWrapper;Landroid/app/Activity;)V

    goto/16 :goto_0

    .line 406
    :cond_7
    sget-object p0, Lcom/yanhua/femv2/utils/IntentWrapper;->showed:Ljava/util/List;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x65
        :pswitch_0
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method protected doesActivityExists()Z
    .locals 3

    .line 457
    sget-object v0, Lcom/yanhua/femv2/utils/IntentWrapper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 458
    iget-object v1, p0, Lcom/yanhua/femv2/utils/IntentWrapper;->intent:Landroid/content/Intent;

    const/high16 v2, 0x10000

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 459
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected startActivitySafely(Landroid/app/Activity;)V
    .locals 1

    .line 467
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/utils/IntentWrapper;->intent:Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 468
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
