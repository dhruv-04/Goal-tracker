-- CreateTable
CREATE TABLE "users" (
    "userId" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "role" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "departmentId" TEXT NOT NULL,
    "managerId" INTEGER,
    "createdAt" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deletedAt" DATETIME,
    CONSTRAINT "users_managerId_fkey" FOREIGN KEY ("managerId") REFERENCES "users" ("userId") ON DELETE SET NULL ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "goalSheet" (
    "goalSheetId" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "status" TEXT NOT NULL,
    "period" TEXT NOT NULL,
    "createdAt" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "empId" INTEGER NOT NULL,
    "managerId" INTEGER NOT NULL,
    CONSTRAINT "goalSheet_empId_fkey" FOREIGN KEY ("empId") REFERENCES "users" ("userId") ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT "goalSheet_managerId_fkey" FOREIGN KEY ("managerId") REFERENCES "users" ("userId") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "goals" (
    "goalId" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "title" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "uom" TEXT NOT NULL,
    "weightage" INTEGER NOT NULL,
    "plannedTarget" TEXT NOT NULL,
    "actualAchievement" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "isShared" BOOLEAN NOT NULL,
    "goalSheetId" INTEGER NOT NULL,
    CONSTRAINT "goals_goalSheetId_fkey" FOREIGN KEY ("goalSheetId") REFERENCES "goalSheet" ("goalSheetId") ON DELETE RESTRICT ON UPDATE CASCADE
);
