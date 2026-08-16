//
//  LiveActivityWidgetBundle.swift
//  LiveActivityWidget
//
//  Created by Abinesh on 09/08/26.
//

import WidgetKit
import SwiftUI

@main
struct LiveActivityWidgetBundle: WidgetBundle {
    var body: some Widget {
        LiveActivityWidget()
        LiveActivityWidgetControl()
    }
}
